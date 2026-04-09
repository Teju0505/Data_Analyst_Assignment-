SELECT user_id, room_no
FROM (
    SELECT
        b.user_id,
        b.room_no,
        b.booking_date,
        ROW_NUMBER() OVER (
            PARTITION BY b.user_id
            ORDER BY b.booking_date DESC
        ) AS rn
    FROM bookings b
) AS t
WHERE rn = 1;

SELECT
    b.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_billing_amount
FROM bookings b
JOIN booking_commercials bc
    ON b.booking_id = bc.booking_id
JOIN items i
    ON bc.item_id = i.item_id
WHERE b.booking_date >= '2021-11-01'
  AND b.booking_date < '2021-12-01'
GROUP BY b.booking_id;

SELECT
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i
    ON bc.item_id = i.item_id
WHERE bc.bill_date >= '2021-10-01'
  AND bc.bill_date < '2021-11-01'
GROUP BY bc.bill_id
HAVING SUM(bc.item_quantity * i.item_rate) > 1000;

WITH monthly_item_orders AS (
    SELECT
        MONTH(bc.bill_date) AS month_no,
        i.item_id,
        i.item_name,
        SUM(bc.item_quantity) AS total_quantity
    FROM booking_commercials bc
    JOIN items i
        ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), i.item_id, i.item_name
),
ranked_items AS (
    SELECT
        month_no,
        item_id,
        item_name,
        total_quantity,
        ROW_NUMBER() OVER (
            PARTITION BY month_no
            ORDER BY total_quantity DESC
        ) AS most_rank,
        ROW_NUMBER() OVER (
            PARTITION BY month_no
            ORDER BY total_quantity ASC
        ) AS least_rank
    FROM monthly_item_orders
)
SELECT
    month_no,
    item_id,
    item_name,
    total_quantity,
    CASE
        WHEN most_rank = 1 THEN 'Most Ordered'
        WHEN least_rank = 1 THEN 'Least Ordered'
    END AS order_type
FROM ranked_items
WHERE most_rank = 1 OR least_rank = 1
ORDER BY month_no, order_type;

WITH monthly_customer_bills AS (
    SELECT
        MONTH(bc.bill_date) AS month_no,
        u.user_id,
        u.name,
        bc.bill_id,
        SUM(bc.item_quantity * i.item_rate) AS bill_amount
    FROM booking_commercials bc
    JOIN bookings b
        ON bc.booking_id = b.booking_id
    JOIN users u
        ON b.user_id = u.user_id
    JOIN items i
        ON bc.item_id = i.item_id
    WHERE YEAR(bc.bill_date) = 2021
    GROUP BY MONTH(bc.bill_date), u.user_id, u.name, bc.bill_id
),
ranked_bills AS (
    SELECT
        month_no,
        user_id,
        name,
        bill_id,
        bill_amount,
        DENSE_RANK() OVER (
            PARTITION BY month_no
            ORDER BY bill_amount DESC
        ) AS bill_rank
    FROM monthly_customer_bills
)
SELECT
    month_no,
    user_id,
    name,
    bill_id,
    bill_amount
FROM ranked_bills
WHERE bill_rank = 2
ORDER BY month_no;
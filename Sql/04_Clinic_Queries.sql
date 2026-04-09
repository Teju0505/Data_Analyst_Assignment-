SELECT
    sales_channel,
    SUM(amount) AS total_revenue
FROM clinic_sales
WHERE YEAR(datetime) = 2021
GROUP BY sales_channel
ORDER BY total_revenue DESC;


SELECT
    c.uid,
    c.name,
    SUM(cs.amount) AS total_spent
FROM clinic_sales cs
JOIN customer c
    ON cs.uid = c.uid
WHERE YEAR(cs.datetime) = 2021
GROUP BY c.uid, c.name
ORDER BY total_spent DESC
LIMIT 10;


WITH revenue_cte AS (
    SELECT
        MONTH(datetime) AS month_no,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
),
expense_cte AS (
    SELECT
        MONTH(datetime) AS month_no,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
    GROUP BY MONTH(datetime)
)
SELECT
    m.month_no,
    COALESCE(r.revenue, 0) AS revenue,
    COALESCE(e.expense, 0) AS expense,
    COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) AS profit,
    CASE
        WHEN COALESCE(r.revenue, 0) - COALESCE(e.expense, 0) > 0
            THEN 'profitable'
        ELSE 'not-profitable'
    END AS status
FROM (
    SELECT 1 AS month_no UNION SELECT 2 UNION SELECT 3 UNION SELECT 4
    UNION SELECT 5 UNION SELECT 6 UNION SELECT 7 UNION SELECT 8
    UNION SELECT 9 UNION SELECT 10 UNION SELECT 11 UNION SELECT 12
) m
LEFT JOIN revenue_cte r
    ON m.month_no = r.month_no
LEFT JOIN expense_cte e
    ON m.month_no = e.month_no
ORDER BY m.month_no;


WITH sales_cte AS (
    SELECT
        cid,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
      AND MONTH(datetime) = 9
    GROUP BY cid
),
expense_cte AS (
    SELECT
        cid,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
      AND MONTH(datetime) = 9
    GROUP BY cid
),
clinic_profit AS (
    SELECT
        cl.city,
        cl.cid,
        cl.clinic_name,
        COALESCE(s.revenue, 0) - COALESCE(e.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN sales_cte s
        ON cl.cid = s.cid
    LEFT JOIN expense_cte e
        ON cl.cid = e.cid
),
ranked_profit AS (
    SELECT
        city,
        cid,
        clinic_name,
        profit,
        ROW_NUMBER() OVER (
            PARTITION BY city
            ORDER BY profit DESC
        ) AS rn
    FROM clinic_profit
)
SELECT
    city,
    cid,
    clinic_name,
    profit
FROM ranked_profit
WHERE rn = 1
ORDER BY city;


WITH sales_cte AS (
    SELECT
        cid,
        SUM(amount) AS revenue
    FROM clinic_sales
    WHERE YEAR(datetime) = 2021
      AND MONTH(datetime) = 9
    GROUP BY cid
),
expense_cte AS (
    SELECT
        cid,
        SUM(amount) AS expense
    FROM expenses
    WHERE YEAR(datetime) = 2021
      AND MONTH(datetime) = 9
    GROUP BY cid
),
clinic_profit AS (
    SELECT
        cl.state,
        cl.cid,
        cl.clinic_name,
        COALESCE(s.revenue, 0) - COALESCE(e.expense, 0) AS profit
    FROM clinics cl
    LEFT JOIN sales_cte s
        ON cl.cid = s.cid
    LEFT JOIN expense_cte e
        ON cl.cid = e.cid
),
ranked_profit AS (
    SELECT
        state,
        cid,
        clinic_name,
        profit,
        DENSE_RANK() OVER (
            PARTITION BY state
            ORDER BY profit ASC
        ) AS profit_rank
    FROM clinic_profit
)
SELECT
    state,
    cid,
    clinic_name,
    profit
FROM ranked_profit
WHERE profit_rank = 2
ORDER BY state;

create table users(user_id varchar(50) primary key,
name varchar(100),
phone_number varchar(20),
mail_id varchar(20),
billing_address varchar(255));


CREATE TABLE bookings (
    booking_id VARCHAR(50) PRIMARY KEY,
    booking_date DATETIME,
    room_no VARCHAR(50),
    user_id VARCHAR(50),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);


CREATE TABLE items (
    item_id VARCHAR(50) PRIMARY KEY,
    item_name VARCHAR(100),
    item_rate DECIMAL(10,2)
);


CREATE TABLE booking_commercials (
    id VARCHAR(50) PRIMARY KEY,
    booking_id VARCHAR(50),
    bill_id VARCHAR(50),
    bill_date DATETIME,
    item_id VARCHAR(50),
    item_quantity DECIMAL(10,2),
    FOREIGN KEY (booking_id) REFERENCES bookings(booking_id),
    FOREIGN KEY (item_id) REFERENCES items(item_id)
);


insert into users
(user_id,name,phone_number,mail_id,billing_address) values
('user1','John Doe','1234567890','john.doe@example.com',
'Chittoor'),('user2','Alex smith','2345678910','alex@example.com',
'Madanapalle'),('user3','mitchell agrawal','3456789102','mitchell@example.com',
'Mangalore');


INSERT INTO items (item_id, item_name, item_rate) VALUES
('Item1', 'Tawa Paratha', 80),
('Item2', 'Mix Veg', 70),
('Item3', 'Maggi', 40),
('Item4', 'Tomato rice', 50);


INSERT INTO bookings (booking_id, booking_date, room_no, user_id) VALUES
('B1', '2021-10-05 10:00:00', '101', 'user1'),
('B2', '2021-11-10 12:30:00', '102', 'user2'),
('B3', '2021-11-15 14:00:00', '103', 'user1'),
('B4', '2021-12-01 09:00:00', '104', 'user3'),
('B5', '2021-09-23 07:36:48', '105', 'user2');


INSERT INTO booking_commercials 
(id, booking_id, bill_id, bill_date, item_id, item_quantity) VALUES

('C1', 'B1', 'BL1', '2021-10-05 11:00:00', 'Item1', 5),
('C2', 'B1', 'BL1', '2021-10-05 11:00:00', 'Item2', 20),

('C3', 'B2', 'BL2', '2021-11-10 13:00:00', 'Item2', 4),
('C4', 'B2', 'BL2', '2021-11-10 13:00:00', 'Item3', 2),

('C5', 'B3', 'BL3', '2021-11-15 15:00:00', 'Item4', 6),

('C6', 'B4', 'BL4', '2021-12-01 10:00:00', 'Item1', 2),
('C7', 'B4', 'BL4', '2021-12-01 10:00:00', 'Item3', 3),

('C8', 'B5', 'BL5', '2021-09-20 09:00:00', 'Item2', 1);

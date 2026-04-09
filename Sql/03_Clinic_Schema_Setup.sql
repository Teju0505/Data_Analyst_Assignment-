CREATE TABLE clinics (
    cid VARCHAR(50) PRIMARY KEY,
    clinic_name VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    country VARCHAR(100)
);


CREATE TABLE customer (
    uid VARCHAR(50) PRIMARY KEY,
    name VARCHAR(100),
    mobile VARCHAR(20)
);


CREATE TABLE clinic_sales (
    oid VARCHAR(50) PRIMARY KEY,
    uid VARCHAR(50),
    cid VARCHAR(50),
    amount DECIMAL(10,2),
    datetime DATETIME,
    sales_channel VARCHAR(50),
    FOREIGN KEY (uid) REFERENCES customer(uid),
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);

CREATE TABLE expenses (
    eid VARCHAR(50) PRIMARY KEY,
    cid VARCHAR(50),
    description VARCHAR(255),
    amount DECIMAL(10,2),
    datetime DATETIME,
    FOREIGN KEY (cid) REFERENCES clinics(cid)
);


INSERT INTO clinics (cid, clinic_name, city, state, country) VALUES
('C1', 'HealthCare Clinic', 'Hyderabad', 'Telangana', 'India'),
('C2', 'City Care Clinic', 'Hyderabad', 'Telangana', 'India'),
('C3', 'Wellness Clinic', 'Delhi', 'Delhi', 'India'),
('C4', 'LifeCare Clinic', 'Mumbai', 'Maharashtra', 'India');


INSERT INTO customer (uid, name, mobile) VALUES
('U1', 'Rahul', '9000000001'),
('U2', 'Priya', '9000000002'),
('U3', 'Amit', '9000000003'),
('U4', 'Sneha', '9000000004'),
('U5', 'Kiran', '9000000005');


INSERT INTO clinic_sales (oid, uid, cid, amount, datetime, sales_channel) VALUES
('O1', 'U1', 'C1', 5000, '2021-09-10 10:00:00', 'online'),
('O2', 'U2', 'C1', 7000, '2021-09-15 12:00:00', 'offline'),
('O3', 'U3', 'C2', 3000, '2021-09-20 14:00:00', 'online'),
('O4', 'U4', 'C2', 2000, '2021-09-25 16:00:00', 'offline'),
('O5', 'U5', 'C3', 10000, '2021-09-12 11:00:00', 'online'),
('O6', 'U1', 'C4', 4000, '2021-09-18 09:00:00', 'offline'),
('O7', 'U2', 'C1', 8000, '2021-10-05 10:00:00', 'online'),
('O8', 'U3', 'C3', 6000, '2021-10-08 13:00:00', 'offline'),
('O9', 'U4', 'C2', 9000, '2021-11-10 15:00:00', 'online'),
('O10', 'U5', 'C4', 12000, '2021-11-12 17:00:00', 'offline');


INSERT INTO expenses (eid, cid, description, amount, datetime) VALUES
('E1', 'C1', 'Medicines', 2000, '2021-09-10 08:00:00'),
('E2', 'C1', 'Staff Salary', 3000, '2021-09-20 18:00:00'),
('E3', 'C2', 'Equipment', 2500, '2021-09-15 10:00:00'),
('E4', 'C3', 'Maintenance', 4000, '2021-09-18 12:00:00'),
('E5', 'C4', 'Utilities', 1500, '2021-09-22 14:00:00'),
('E6', 'C1', 'Medicines', 3000, '2021-10-10 10:00:00'),
('E7', 'C3', 'Staff Salary', 3500, '2021-10-12 12:00:00'),
('E8', 'C2', 'Equipment', 4000, '2021-11-15 09:00:00'),
('E9', 'C4', 'Maintenance', 5000, '2021-11-18 11:00:00');

# SESSION 16.

# TASK 1.

CREATE DATABASE IF NOT EXISTS gym_membership_db;
# TAsk 1.
USE gym_membership_db;

CREATE TABLE member_contacts (
    member_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    member_code VARCHAR(30));

# TAsk 2.
INSERT INTO member_contacts
(member_id, full_name, member_code)
VALUES
(1, ' rEKHA patel ', ' gym-ahd-0007'),
(2, 'aMIT shah', 'gym_ahd_0008'),
(3, ' PRIYA desai ', ' gym-ahd-0009 '),
(4, 'rAHUL mehta', 'gym_ahd_0010'),
(5, ' neHA joshi ', 'gym-ahd-0011'),
(6, 'vIKRAM patel', 'gym_ahd_0012'),
(7, ' kAVYA shah ', 'gym-ahd-0013'),
(8, 'ROHAN desai ', 'gym_ahd_0014'),
(9, ' pOOJA mehta', ' gym-ahd-0015'),
(10, 'aRjun joshi', 'gym_ahd_0016'),
(11, ' sNEHA patel ', 'gym-ahd-0017'),
(12, 'mANISH shah ', 'gym_ahd_0018');

# TASK 3.
SELECT
    member_id,
    CONCAT(UPPER(LEFT(TRIM(full_name), 1)),
          LOWER(SUBSTR(TRIM(full_name), 2))) AS clean_name

FROM member_contacts;

# TASK  4.
SELECT
    member_id,
    REPLACE(UPPER(TRIM(member_code)),'_','-') AS clean_code,

    SUBSTR(REPLACE(UPPER(TRIM(member_code)), '_', '-'),5, 3) AS branch_code,
    RIGHT(REPLACE(UPPER(TRIM(member_code)), '_', '-'),4) AS serial_no
FROM member_contacts;

# TASK 5
SELECT
    member_id,
    CONCAT(UPPER(LEFT(TRIM(full_name), 1)),
          LOWER(SUBSTR(TRIM(full_name), 2))) AS clean_name,

    REPLACE(UPPER(TRIM(member_code)),'_','-') AS clean_code,

    CONCAT(UPPER(LEFT(TRIM(full_name), 1)),
        LOWER(SUBSTR(TRIM(full_name), 2)),' (',
        SUBSTR(REPLACE(UPPER(TRIM(member_code)), '_', '-'),5, 3),')') AS label

FROM member_contacts;

SELECT COUNT(*) AS total_members
FROM member_contacts;
#|-----------------------------------------------|

# SESSION 17.

 # TASK 1.
 USE gym_membership_db;

CREATE TABLE gym_activity (
    member_id INT PRIMARY KEY,
    visits_last_30_days INT,
    monthly_fee_inr INT,
    FOREIGN KEY (member_id) REFERENCES members(member_id)
);

INSERT INTO gym_activity
(member_id, visits_last_30_days, monthly_fee_inr)
VALUES
(1, 2, 900),
(2, 5, 1200),
(3, 18, 2000),
(4, 10, 1500),
(5, 0, 800),
(6, 22, 2500),
(7, 7, 1100),
(8, 16, 1800),
(9, 12, 1600),
(10, 3, 1000),
(11, 25, 2200),
(12, 8, 1300),
(13, 19, 1900),
(14, 1, 1400),
(15, 14, 1700);

# TASK 2.
SELECT
    member_id,
    visits_last_30_days,
    CASE
        WHEN visits_last_30_days >= 16 THEN 'Regular'
        WHEN visits_last_30_days BETWEEN 8 AND 15 THEN 'Occasional'
        ELSE 'Dormant'
    END AS engagement
FROM gym_activity
ORDER BY member_id;

# TASK 3.
SELECT
    CASE
        WHEN monthly_fee_inr < 1200 THEN 'Basic'
        WHEN monthly_fee_inr BETWEEN 1200 AND 1799 THEN 'Standard'
        ELSE 'Premium'
    END AS fee_category,

    COUNT(member_id) AS total_members,
    SUM(monthly_fee_inr) AS total_fees

FROM gym_activity

GROUP BY
    CASE
        WHEN monthly_fee_inr < 1200 THEN 'Basic'
        WHEN monthly_fee_inr BETWEEN 1200 AND 1799 THEN 'Standard'
        ELSE 'Premium'
    END

ORDER BY total_fees;

# TASK 4.
SELECT
    m.member_name,
    ga.visits_last_30_days,

    CASE
        WHEN ga.visits_last_30_days < 4 THEN 'Churn Risk'
        WHEN ga.visits_last_30_days < 8 THEN 'Watch'
        ELSE 'Healthy'
    END AS risk_label

FROM members AS m

INNER JOIN gym_activity AS ga
    ON m.member_id = ga.member_id

ORDER BY ga.visits_last_30_days ASC;
#|------------------------------------------------------------------------|

# SESSION 18.

# TASk 1.
CREATE DATABASE IF NOT EXISTS society_energy_db;

USE society_energy_db;

CREATE TABLE IF NOT EXISTS meter_readings (
    reading_id INT PRIMARY KEY,
    flat_no VARCHAR(10),
    wing CHAR(1),
    reading_date DATE,
    units_kwh INT,
    rate_per_unit DECIMAL(4,2)
);

INSERT INTO meter_readings
(reading_id, flat_no, wing, reading_date, units_kwh, rate_per_unit)
VALUES
-- Wing A
(1, 'A-101', 'A', '2026-07-05', 120, 5.50),
(2, 'A-102', 'A', '2026-07-06', 180, 6.00),
(3, 'A-103', 'A', '2026-07-07', 250, 6.50),
(4, 'A-104', 'A', '2026-07-08', 320, 7.00),

(5, 'A-101', 'A', '2026-08-05', 150, 5.50),
(6, 'A-102', 'A', '2026-08-06', 200, 6.00),
(7, 'A-103', 'A', '2026-08-07', 280, 6.50),
(8, 'A-104', 'A', '2026-08-08', 350, 7.00),

(9, 'A-101', 'A', '2026-09-05', 170, 5.50),
(10, 'A-102', 'A', '2026-09-06', 220, 6.00),
(11, 'A-103', 'A', '2026-09-07', 300, 6.50),
(12, 'A-104', 'A', '2026-09-08', 400, 7.00),

-- Wing B
(13, 'B-101', 'B', '2026-07-05', 140, 5.75),
(14, 'B-102', 'B', '2026-07-06', 190, 6.25),
(15, 'B-103', 'B', '2026-07-07', 270, 6.75),
(16, 'B-104', 'B', '2026-07-08', 330, 7.25),

(17, 'B-101', 'B', '2026-08-05', 160, 5.75),
(18, 'B-102', 'B', '2026-08-06', 210, 6.25),
(19, 'B-103', 'B', '2026-08-07', 290, 6.75),
(20, 'B-104', 'B', '2026-08-08', 360, 7.25),

(21, 'B-101', 'B', '2026-09-05', 200, 5.75),
(22, 'B-102', 'B', '2026-09-06', 240, 6.25),
(23, 'B-103', 'B', '2026-09-07', 310, 6.75),
(24, 'B-104', 'B', '2026-09-08', 420, 7.25),

-- Wing C
(25, 'C-101', 'C', '2026-07-05', 100, 6.00),
(26, 'C-102', 'C', '2026-07-06', 210, 6.50),
(27, 'C-103', 'C', '2026-07-07', 290, 7.00),
(28, 'C-104', 'C', '2026-07-08', 340, 7.50),

(29, 'C-101', 'C', '2026-08-05', 130, 6.00),
(30, 'C-102', 'C', '2026-08-06', 230, 6.50),
(31, 'C-103', 'C', '2026-08-07', 310, 7.00),
(32, 'C-104', 'C', '2026-08-08', 370, 7.50),

(33, 'C-101', 'C', '2026-09-05', 180, 6.00),
(34, 'C-102', 'C', '2026-09-06', 260, 6.50),
(35, 'C-103', 'C', '2026-09-07', 390, 7.00),
(36, 'C-104', 'C', '2026-09-08', 450, 7.50);

# TASk 2.
CREATE OR REPLACE VIEW v_monthly_flat_bill AS
SELECT
    flat_no,
    wing,
    MONTH(reading_date) AS bill_month,
    units_kwh,
    ROUND(units_kwh * rate_per_unit, 2) AS bill_amount_inr
FROM meter_readings;
SELECT * FROM v_monthly_flat_bill;

# TASK 3.
CREATE OR REPLACE VIEW v_wing_a_readings AS
SELECT *
FROM meter_readings
WHERE wing = 'A';
SELECT * FROM v_wing_a_readings;

UPDATE v_wing_a_readings
SET units_kwh = 135
WHERE reading_id = 1;

SELECT *
FROM meter_readings
WHERE reading_id = 1;


# TASK 4.

CREATE OR REPLACE VIEW v_wing_summary AS
SELECT
    wing,
    SUM(units_kwh) AS total_units,
    ROUND(AVG(units_kwh * rate_per_unit), 2) AS average_bill
FROM meter_readings
GROUP BY wing;

SELECT * FROM v_wing_summary;
#|---------------------------------------------------------------------|

# SESSION 19.

# TASK 1.

USE society_energy_db;

CREATE TABLE meter_readings_big (
    reading_id INT PRIMARY KEY,
    flat_no VARCHAR(10),
    reading_date DATE,
    units_kwh INT);

SET SESSION cte_max_recursion_depth = 100000;

INSERT INTO meter_readings_big (reading_id, flat_no, reading_date, units_kwh)
WITH RECURSIVE numbers AS (SELECT 1 AS n UNION ALL SELECT n + 1 FROM numbers WHERE n < 100000)
SELECT
    n,
    CONCAT(CHAR(65 + (MOD(n - 1, 200) DIV 50)),'-',101 + MOD(n - 1, 50)),
    DATE_ADD('2024-01-01', INTERVAL MOD(n - 1, 731) DAY),
    100 + MOD(n * 7, 401)
FROM numbers;

# TASK 2.

SELECT * FROM meter_readings_big
WHERE flat_no = 'B-107';

EXPLAIN
SELECT * FROM meter_readings_big
WHERE flat_no = 'B-107';

# TASK 3.

CREATE INDEX idx_flat_no
ON meter_readings_big (flat_no);

EXPLAIN
SELECT * FROM meter_readings_big
WHERE flat_no = 'B-107';

# TASK 4.

EXPLAIN
SELECT *
FROM meter_readings_big
WHERE YEAR(reading_date) = 2025
AND MONTH(reading_date) = 10;

CREATE INDEX idx_reading_date
ON meter_readings_big (reading_date);

-- Query 2:
EXPLAIN
SELECT *
FROM meter_readings_big
WHERE reading_date >= '2025-10-01'
AND reading_date < '2025-11-01';


 
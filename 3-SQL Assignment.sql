# SESSION 10.
USE tiffin_service_db;

# Task 1.

SELECT
    p.partner_name,
    m.partner_name AS manager_name
FROM delivery_partners p
LEFT JOIN delivery_partners m
ON p.manager_id = m.partner_id;

# Task 2.

DROP TABLE IF EXISTS delivery_partners;

CREATE TABLE delivery_partners (
    partner_id INT PRIMARY KEY,
    partner_name VARCHAR(100),
    manager_id INT
);

INSERT INTO delivery_partners
(partner_id, partner_name, manager_id)
VALUES
(1, 'Aarav Sharma', NULL),
(2, 'Meera Joshi', 1),
(3, 'Kabir Patel', 1),
(4, 'Riya Desai', 1),
(5, 'Ishaan Mehta', NULL),
(6, 'Anaya Shah', 5),
(7, 'Vivaan Rao', 5),
(8, 'Diya Kulkarni', 5);

drop table if exists meal_types;


CREATE TABLE meal_types (
    meal_type_id INT PRIMARY KEY,
    meal_type VARCHAR(30)
);

drop table if exists delivery_slots;

CREATE TABLE delivery_slots (
    slot_id INT PRIMARY KEY,
    slot_name VARCHAR(30)
);

select * from delivery_slots;

INSERT INTO meal_types
VALUES
(1, 'Veg'),
(2, 'Jain'),
(3, 'Diet');

INSERT INTO delivery_slots
VALUES
(1, 'Lunch'),
(2, 'Dinner');

select * from meal_types;
select * from delivery_slots;

SELECT
    m.meal_type,
    d.slot_name
FROM meal_types m
CROSS JOIN delivery_slots d;

drop table if exists customer_feedback;
CREATE TABLE customer_feedback (
    feedback_id INT PRIMARY KEY,
    customer_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5)
);
INSERT INTO customer_feedback
VALUES
(1, 101, 5),
(2, 102, 4),
(3, 103, 5),
(4, 104, 3),
(5, 105, 4),
(6, 106, 2),
(7, 9001, 1),
(8, 9002, 2);

# TASK 4
SELECT
    f.feedback_id,
    f.customer_id,
    f.rating,
    c.customer_id AS matched_customer_id
FROM customer_feedback f
LEFT JOIN customers c
ON f.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

# TASK 5

SELECT
    f.feedback_id,
    c.customer_id,
    f.rating
FROM customer_feedback f
RIGHT JOIN customers c
ON f.customer_id = c.customer_id
WHERE f.feedback_id IS NULL;

# SESSION 11.

-- Two Wheeler Subqueries Project

CREATE DATABASE two_wheeler_db;

USE two_wheeler_db;

CREATE TABLE listings (
    listing_id INT PRIMARY KEY,
    brand VARCHAR(50),
    model VARCHAR(50),
    year INT,
    kms_driven INT,
    price_inr DECIMAL(10,2),
    city VARCHAR(50)
);

INSERT INTO listings
(listing_id, brand, model, year, kms_driven, price_inr, city)
VALUES
(1, 'Veltrix', 'V1 Sport', 2020, 18000, 85000, 'Mumbai'),
(2, 'Motora', 'M2 Classic', 2019, 25000, 65000, 'Pune'),
(3, 'Zentora', 'Z1 Pro', 2022, 12000, 120000, 'Surat'),
(4, 'Rydex', 'R1 Street', 2018, 35000, 45000, 'Delhi'),
(5, 'Veltrix', 'V2 Max', 2021, 15000, 95000, 'Mumbai'),
(6, 'Motora', 'M3 Sport', 2020, 22000, 78000, 'Pune'),
(7, 'Zentora', 'Z2 Plus', 2023, 8000, 145000, 'Surat'),
(8, 'Rydex', 'R2 Classic', 2016, 50000, 20000, 'Delhi'),
(9, 'Rydex', 'R3 Pro', 2016, 42000, 35000, 'Ahmedabad'),
(10, 'Veltrix', 'V3 Street', 2022, 10000, 110000, 'Pune'),
(11, 'Motora', 'M4 Classic', 2018, 30000, 55000, 'Surat'),
(12, 'Zentora', 'Z3 Sport', 2024, 5000, 150000, 'Mumbai'),
(13, 'Veltrix', 'V4 Pro', 2019, 27000, 72000, 'Delhi'),
(14, 'Motora', 'M5 Max', 2021, 16000, 90000, 'Ahmedabad'),
(15, 'Zentora', 'Z4 Street', 2020, 20000, 105000, 'Pune'),
(16, 'Rydex', 'R4 Sport', 2022, 14000, 80000, 'Surat'),
(17, 'Veltrix', 'V5 Classic', 2023, 9000, 130000, 'Ahmedabad'),
(18, 'Motora', 'M6 Pro', 2024, 6000, 125000, 'Mumbai'),
(19, 'Zentora', 'Z5 Max', 2017, 45000, 40000, 'Delhi'),
(20, 'Rydex', 'R5 Street', 2021, 19000, 60000, 'Pune');

SELECT * FROM listings;

# TASK 2.

SELECT
    listing_id,
    brand,
    model,
    year,
    price_inr,

    price_inr - (SELECT AVG(price_inr)
				FROM listings) AS gap_from_avg_inr

FROM listings
WHERE price_inr > (SELECT AVG(price_inr)
				   FROM listings);
                   
# TASK 3.
SELECT
    listing_id,
    brand,
    model,
    year,
    price_inr,
    city

FROM listings

WHERE (brand, year) = (
    SELECT brand, year
    FROM listings
    ORDER BY price_inr ASC
    LIMIT 1
);

# TASK 4.
SELECT
    brand,
    avg_brand_price

FROM (SELECT
        brand,
        ROUND(AVG(price_inr), 2) AS avg_brand_price
    FROM listings
    GROUP BY brand) AS brand_avg

WHERE avg_brand_price > (SELECT AVG(price_inr)
                         FROM listings);
#|--------------------------------------------------------|

# SESSION 12.
# TASK 1.

USE two_wheeler_db;

CREATE TABLE yearly_resales 
    (sale_year INT,
    brand VARCHAR(50),
    units_sold INT);

INSERT INTO yearly_resales
(sale_year, brand, units_sold)
VALUES
(2019, 'Veltrix', 120),
(2019, 'Motora', 180),
(2019, 'Rydex', 90),

(2020, 'Veltrix', 150),
(2020, 'Motora', 200),
(2020, 'Rydex', 110),

(2021, 'Veltrix', 180),
(2021, 'Motora', 220),
(2021, 'Rydex', 140),

(2022, 'Veltrix', 210),
(2022, 'Motora', 250),
(2022, 'Rydex', 160),

(2023, 'Veltrix', 250),
(2023, 'Motora', 280),
(2023, 'Rydex', 190),

(2024, 'Veltrix', 300),
(2024, 'Motora', 320),
(2024, 'Rydex', 220),

(2025, 'Veltrix', 350),
(2025, 'Motora', 380),
(2025, 'Rydex', 260);

SELECT * FROM yearly_resales;

# TASK 2.

WITH yearly_totals AS (SELECT
        sale_year,
        SUM(units_sold) AS total_units
    FROM yearly_resales
    GROUP BY sale_year)

SELECT
    sale_year,
    total_units
FROM yearly_totals
ORDER BY sale_year;

# TASK 3.
WITH yearly_totals AS (SELECT
        sale_year,
        SUM(units_sold) AS total_units
    FROM yearly_resales
    GROUP BY sale_year)

SELECT
    cur.sale_year,
    cur.total_units AS current_year_units,
    prev.total_units AS previous_year_units,

    ROUND(((cur.total_units - prev.total_units)
        / prev.total_units) * 100,1) AS yoy_growth_pct

FROM yearly_totals AS cur

JOIN yearly_totals AS prev
    ON cur.sale_year = prev.sale_year + 1

ORDER BY cur.sale_year;

# TASK 4.

WITH brand_totals AS (SELECT
        brand,
        SUM(units_sold) AS total_units
    FROM yearly_resales
    GROUP BY brand),

top_brand AS (SELECT
        brand,
        total_units
    FROM brand_totals
    ORDER BY total_units DESC
    LIMIT 1)

SELECT
    tb.brand,
    tb.total_units,
    ROUND((tb.total_units / all_sales.total_units) * 100,2) AS sales_share_pct

FROM top_brand AS tb

CROSS JOIN (SELECT SUM(units_sold) AS total_units
    FROM yearly_resales) AS all_sales;

# SESSION 13    
# TASK 1.

create database if not exists upi_payments_db;

use upi_payments_db;

DROP TABLE IF EXISTS payments;

CREATE TABLE payments (payment_id INT PRIMARY KEY,
    sender_handle VARCHAR(100) NOT NULL,
    merchant_category VARCHAR(50) NOT NULL,
    amount_inr DECIMAL(10,2) NOT NULL,
    paid_on DATE NOT NULL);

# TASK 2.

INSERT INTO payments
(payment_id, sender_handle, merchant_category, amount_inr, paid_on)
VALUES
(1001, 'asha@fictbank', 'Food', 250, '2026-10-01'),
(1002, 'asha@fictbank', 'Food', 250, '2026-10-08'),
(1003, 'asha@fictbank', 'Travel', 850, '2026-10-12'),
(1004, 'asha@fictbank', 'Shopping', 1200, '2026-10-20'),

(1005, 'rohan@mockupi', 'Food', 180, '2026-10-02'),
(1006, 'rohan@mockupi', 'Travel', 640, '2026-10-09'),
(1007, 'rohan@mockupi', 'Utilities', 1450, '2026-10-15'),
(1008, 'rohan@mockupi', 'Shopping', 999, '2026-10-25'),

(1009, 'meera@samplepay', 'Food', 320, '2026-10-03'),
(1010, 'meera@samplepay', 'Travel', 2100, '2026-10-10'),
(1011, 'meera@samplepay', 'Utilities', 760, '2026-10-18'),
(1012, 'meera@samplepay', 'Shopping', 3999, '2026-10-28'),

(1013, 'kabir@fictupi', 'Food', 95, '2026-10-04'),
(1014, 'kabir@fictupi', 'Travel', 450, '2026-10-11'),
(1015, 'kabir@fictupi', 'Utilities', 890, '2026-10-19'),
(1016, 'kabir@fictupi', 'Shopping', 550, '2026-10-29'),

(1017, 'sana@demobank', 'Food', 410, '2026-10-05'),
(1018, 'sana@demobank', 'Travel', 1750, '2026-10-13'),
(1019, 'sana@demobank', 'Utilities', 220, '2026-10-21'),
(1020, 'sana@demobank', 'Shopping', 2750, '2026-10-30'),

(1021, 'dev@tryupi', 'Food', 60, '2026-10-06'),
(1022, 'dev@tryupi', 'Travel', 3999, '2026-10-14'),
(1023, 'dev@tryupi', 'Utilities', 4000, '2026-10-22'),
(1024, 'dev@tryupi', 'Shopping', 1600, '2026-10-31');

# TASK 3
SELECT
    payment_id,
    sender_handle,
    merchant_category,
    amount_inr,
    paid_on,

    ROUND(AVG(amount_inr) OVER (), 2)
    AS overall_avg,

    ROUND(amount_inr - AVG(amount_inr) OVER (),2) AS diff_from_avg

FROM payments
ORDER BY payment_id;

# TASK 4
SELECT
    payment_id,
    sender_handle,
    merchant_category,
    amount_inr,

    ROUND(AVG(amount_inr) OVER (PARTITION BY merchant_category), 2) AS category_avg,

    SUM(amount_inr) OVER (PARTITION BY merchant_category) AS category_total,

    ROUND(amount_inr * 100.0 /SUM(amount_inr) OVER (PARTITION BY merchant_category), 2) AS category_share_pct

FROM payments
ORDER BY merchant_category, payment_id;
#|-------------------------------------------------------------|

# SESSION 14.
# TASK 1.

use upi_payments_db;
SELECT
    sender_handle,
    payment_id,
    merchant_category,
    amount_inr,
    paid_on,
    ROW_NUMBER() OVER (PARTITION BY sender_handle ORDER BY paid_on DESC, payment_id DESC) AS payment_no
FROM payments;

# TASK 2.
SELECT
    merchant_category,
    payment_id,
    sender_handle,
    amount_inr,

    RANK() OVER (PARTITION BY merchant_category ORDER BY amount_inr DESC) AS amount_rank,

    DENSE_RANK() OVER (PARTITION BY merchant_category ORDER BY amount_inr DESC) AS dense_amount_rank

FROM payments
ORDER BY merchant_category, amount_inr DESC;

# TASK 3.
WITH latest_payments AS (
    SELECT
        sender_handle,
        paid_on,
        amount_inr,

        ROW_NUMBER() OVER (PARTITION BY sender_handle ORDER BY paid_on DESC, payment_id DESC) AS rn
    FROM payments)

SELECT
    sender_handle,
    paid_on,
    amount_inr
FROM latest_payments
WHERE rn = 1
ORDER BY sender_handle;

# TASK 4.

WITH category_ranking AS (
    SELECT
        merchant_category,
        payment_id,
        sender_handle,
        amount_inr,

        DENSE_RANK() OVER (PARTITION BY merchant_category ORDER BY amount_inr DESC) AS amount_rank
    FROM payments)

SELECT
    merchant_category,
    payment_id,
    sender_handle,
    amount_inr,
    amount_rank
FROM category_ranking
WHERE amount_rank <= 2
ORDER BY merchant_category, amount_inr DESC;
#|------------------------------------------------------------|

# SESSION 15.

# TASK 1.
CREATE DATABASE IF NOT EXISTS gym_membership_db;

USE gym_membership_db;

DROP TABLE IF EXISTS members;

CREATE TABLE members (
    member_id INT PRIMARY KEY,
    member_name VARCHAR(100),
    joined_on DATE,
    plan_months INT,
    last_visit DATE);

INSERT INTO members
(member_id, member_name, joined_on, plan_months, last_visit)
VALUES
(1, 'Aarav Shah', '2025-06-15', 12, '2026-11-10'),
(2, 'Riya Patel', '2026-06-05', 6, '2026-11-12'),
(3, 'Kabir Mehta', '2026-07-10', 6, '2026-10-25'),
(4, 'Anaya Desai', '2026-08-01', 3, '2026-11-05'),
(5, 'Vivaan Joshi', '2026-09-15', 3, '2026-11-14'),
(6, 'Diya Shah', '2026-10-01', 3, '2026-11-01'),
(7, 'Arjun Patel', '2025-12-20', 12, '2026-10-30'),
(8, 'Meera Shah', '2026-03-10', 12, '2026-11-08'),
(9, 'Ishaan Mehta', '2026-10-15', 1, '2026-11-11'),
(10, 'Sara Desai', '2026-05-20', 6, '2026-10-15'),
(11, 'Reyansh Joshi', '2026-09-01', 1, '2026-11-13'),
(12, 'Kiara Patel', '2026-07-01', 6, '2026-09-20'),
(13, 'Atharv Shah', '2026-10-20', 1, '2026-11-15'),
(14, 'Myra Mehta', '2026-04-15', 12, '2026-10-05'),
(15, 'Advait Desai', '2026-08-20', 3, '2026-09-15');

select * from members;

# TASK 2.
SELECT
    member_name,

    YEAR(joined_on) AS join_year,
    MONTH(joined_on) AS join_month,
    DAY(joined_on) AS join_day,

    NOW() AS checked_at,
    DATE(NOW()) AS today_only

FROM members;

# TASK 3.
SELECT
    member_name,
    joined_on,
    plan_months,
    DATE_ADD(joined_on, INTERVAL plan_months MONTH) AS expiry_date,
    DATE_SUB(DATE_ADD(joined_on, INTERVAL plan_months MONTH), INTERVAL 7 DAY) AS reminder_date
FROM members
ORDER BY expiry_date;

# TAsk 4.
SELECT
    member_name,
    DATE_ADD(joined_on,
        INTERVAL plan_months MONTH) AS expiry_date,
    DATEDIFF(DATE_ADD(joined_on, INTERVAL plan_months MONTH),'2026-11-30') AS days_left
FROM members
WHERE DATE_ADD(joined_on, INTERVAL plan_months MONTH) > '2026-11-30'
AND DATE_ADD(joined_on, INTERVAL plan_months MONTH) <= DATE_ADD('2026-11-30', INTERVAL 30 DAY)

ORDER BY expiry_date;






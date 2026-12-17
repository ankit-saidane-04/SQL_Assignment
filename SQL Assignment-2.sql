use coaching_class_db;

select * from class_marks;

select DISTINCT student_name
from class_marks;

select Distinct batch, subject
from class_marks;

select student_name, subject, marks_out_0f_100
from class_marks
order by marks_out_of_100 desc, student_name asc;   

SELECT student_name, subject, marks_out_of_100
FROM class_marks
WHERE subject = 'Maths'
ORDER BY marks_out_of_100 DESC
LIMIT 5;

SELECT student_name, subject, marks_out_of_100
FROM class_marks
ORDER BY marks_out_of_100 DESC, student_name ASC
LIMIT 5 OFFSET 5;

SELECT student_name, subject, attendance_pct
FROM class_marks
ORDER BY attendance_pct ASC
LIMIT 3;
#|-------------------------------------------|

# SESSION 6. 

# Task 1.
select 
		count(*) as total_papers,
        sum(marks_out_of_100) as total_marks,
        round(avg(marks_out_of_100), 2) as avg_marks,
        min(marks_out_of_100) as lowest_mark,
        max(marks_out_of_100) as highest_mark
from class_marks;

# Task 2.
SELECT
    MIN(attendance_pct) AS lowest_attendance,
    MAX(attendance_pct) AS highest_attendance,
    ROUND(AVG(attendance_pct), 1) AS avg_attendance
FROM class_marks
WHERE batch = 'Evening'; 

SELECT
    COUNT(*) AS papers_below_35
FROM class_marks
WHERE marks_out_of_100 < 35;

# Task 3
 SELECT
    ROUND(AVG(marks_out_of_100 >= 75) * 100, 2) AS distinction_pct
FROM class_marks;
#|-------------------------------------------------|
		
# SESSION 7.
# Task 1.

SELECT
    batch,
    COUNT(*) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks,
    MAX(marks_out_of_100) AS best_mark
FROM class_marks
GROUP BY batch
ORDER BY avg_marks DESC;

# Task 2.
SELECT
    subject,
    batch,
    COUNT(*) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks
FROM class_marks
GROUP BY subject, batch
HAVING AVG(marks_out_of_100) >= 60
   AND COUNT(*) >= 3;

# Task 3.
SELECT
    batch,
    COUNT(*) AS papers,
    ROUND(AVG(attendance_pct), 1) AS avg_attendance
FROM class_marks
WHERE exam_date >= '2026-09-01'
GROUP BY batch
HAVING AVG(attendance_pct) > 70;

# Task 4.
SELECT
    student_name,
    COUNT(*) AS papers,
    ROUND(AVG(marks_out_of_100), 1) AS avg_marks,
    MAX(marks_out_of_100) AS best_mark
FROM class_marks
GROUP BY student_name
HAVING AVG(marks_out_of_100) >= 70
ORDER BY avg_marks DESC
LIMIT 5;
#|-----------------------------------|

#SESSION 8.

create database tiffin_service_db;
use tiffin_service_db;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100),
    area VARCHAR(100),
    plan_type VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    meal_type VARCHAR(50),
    amount_inr DECIMAL(10,2),

    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

INSERT INTO customers
(customer_id, customer_name, area, plan_type)
VALUES
(1, 'Rahul Patel', 'Adajan', 'Monthly'),
(2, 'Amit Shah', 'Vesu', 'Weekly'),
(3, 'Priya Desai', 'Citylight', 'Monthly'),
(4, 'Neha Mehta', 'Varachha', 'Daily'),
(5, 'Karan Joshi', 'Katargam', 'Weekly'),
(6, 'Riya Shah', 'Pal', 'Monthly'),
(7, 'Jay Patel', 'Udhna', 'Daily'),
(8, 'Sneha Modi', 'Piplod', 'Weekly');

# TASK 3.
INSERT INTO orders
(order_id, customer_id, order_date, meal_type, amount_inr)
VALUES
(101, 1, '2026-11-01', 'Lunch', 100),
(102, 2, '2026-11-01', 'Dinner', 120),
(103, 3, '2026-11-02', 'Lunch', 150),
(104, 4, '2026-11-02', 'Dinner', 180),
(105, 5, '2026-11-03', 'Lunch', 90),
(106, 6, '2026-11-03', 'Dinner', 110),
(107, 1, '2026-11-04', 'Dinner', 130),
(108, 2, '2026-11-04', 'Lunch', 80),
(109, 3, '2026-11-05', 'Dinner', 160),
(110, 4, '2026-11-05', 'Lunch', 140),
(111, 5, '2026-11-06', 'Dinner', 100),
(112, 6, '2026-11-06', 'Lunch', 170),
(113, 1, '2026-11-07', 'Lunch', 60),
(114, 2, '2026-11-07', 'Dinner', 150),
(115, 3, '2026-11-08', 'Lunch', 120),
(116, 4, '2026-11-08', 'Dinner', 90),
(117, 5, '2026-11-09', 'Lunch', 180),
(118, 6, '2026-11-09', 'Dinner', 130),
(119, 1, '2026-11-10', 'Dinner', 110),
(120, 3, '2026-11-10', 'Dinner', 100);

SELECT
    c.customer_name,
    c.area,
    o.order_date,
    o.meal_type,
    o.amount_inr
FROM customers AS c
INNER JOIN orders AS o
ON c.customer_id = o.customer_id;

SELECT
    c.customer_name,
    c.area
FROM customers AS c
LEFT JOIN orders AS o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

SELECT
    c.customer_name,
    c.area
FROM orders AS o
RIGHT JOIN customers AS c
ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

# SESSION 9.

USE tiffin_service_db;

CREATE TABLE delivery_partners (
    partner_id INT PRIMARY KEY,
    partner_name VARCHAR(100),
    manager_id INT NULL,
    FOREIGN KEY (manager_id)
        REFERENCES delivery_partners(partner_id)
);

INSERT INTO delivery_partners
(partner_id, partner_name, manager_id)
VALUES
(1, 'Aarav', NULL),
(2, 'Diya', NULL),
(3, 'Kabir', 1),
(4, 'Isha', 1),
(5, 'Rohan', 2),
(6, 'Anaya', 2),
(7, 'Vivaan', 1),
(8, 'Mira', 2);

SELECT
    p.partner_name,
    m.partner_name AS manager_name
FROM delivery_partners AS p
LEFT JOIN delivery_partners AS m
ON p.manager_id = m.partner_id;

# TASK 2.

CREATE TABLE meal_types (
    meal_type_id INT PRIMARY KEY,
    meal_type VARCHAR(50)
);

CREATE TABLE delivery_slots (
    slot_id INT PRIMARY KEY,
    slot_name VARCHAR(50)
);

INSERT INTO meal_types VALUES
(1, 'Veg'),
(2, 'Jain'),
(3, 'Diet');

INSERT INTO delivery_slots VALUES
(1, 'Lunch'),
(2, 'Dinner');

SELECT
    m.meal_type,
    d.slot_name
FROM meal_types AS m
CROSS JOIN delivery_slots AS d;

# TASK 3.

CREATE TABLE customer_feedback (
    feedback_id INT PRIMARY KEY,
    customer_id INT,
    rating INT CHECK (rating BETWEEN 1 AND 5)
);

INSERT INTO customer_feedback VALUES
(1, 1, 5),
(2, 2, 4),
(3, 3, 5),
(4, 4, 3),
(5, 5, 4),
(6, 6, 5),
(7, 900, 2),
(8, 901, 1);

SELECT
    cf.feedback_id,
    cf.customer_id,
    cf.rating,
    c.customer_name
FROM customer_feedback AS cf
LEFT JOIN customers AS c
ON cf.customer_id = c.customer_id
WHERE c.customer_id IS NULL;

SELECT
    cf.feedback_id,
    c.customer_id,
    cf.rating,
    c.customer_name
FROM customer_feedback AS cf
RIGHT JOIN customers AS c
ON cf.customer_id = c.customer_id
WHERE cf.feedback_id IS NULL;

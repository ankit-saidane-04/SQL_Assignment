# SESSION 1.

DROP DATABASE IF EXISTS kirana_store_db;

CREATE DATABASE kirana_store_db;

USE kirana_store_db;

-- 1. Create products table
CREATE TABLE products (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    unit_price_inr DECIMAL(8,2) NOT NULL,
    stock_qty INT NOT NULL
);

-- Insert 12 products across four categories
INSERT INTO products
    (product_id, product_name, category, unit_price_inr, stock_qty)
VALUES
    (1,  'Toor Dal 1kg',       'Pulses',  165.00, 35),
    (2,  'Moong Dal 1kg',      'Pulses',  140.00, 18),
    (3,  'Chana Dal 1kg',      'Pulses',   85.00, 12),
    (4,  'Urad Dal 1kg',       'Pulses',  155.00, 25),
    (5,  'Basmati Rice 1kg',   'Grains',  220.00, 15),
    (6,  'Wheat Flour 5kg',    'Grains',  210.00, 40),
    (7,  'Rice 1kg',           'Grains',   65.00,  9),
    (8,  'Premium Rice 5kg',   'Grains',  650.00,  8),
    (9,  'Sunflower Oil 1L',   'Oils',    180.00, 22),
    (10, 'Groundnut Oil 1L',   'Oils',    240.00, 14),
    (11, 'Potato Chips',       'Snacks',   20.00, 60),
    (12, 'Mixed Namkeen 500g', 'Snacks',   95.00, 16);

-- 2. Create sales table
CREATE TABLE sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    sale_date DATE NOT NULL,
    CONSTRAINT fk_sales_products
        FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- Insert 15 sales rows from 1 October to 5 October 2026
INSERT INTO sales (product_id, quantity, sale_date)
VALUES
    (1,  2, '2026-10-01'),
    (5,  1, '2026-10-01'),
    (11, 5, '2026-10-01'),
    (2,  3, '2026-10-02'),
    (6,  2, '2026-10-02'),
    (9,  1, '2026-10-02'),
    (12, 4, '2026-10-02'),
    (3,  2, '2026-10-03'),
    (8,  1, '2026-10-03'),
    (10, 2, '2026-10-03'),
    (4,  3, '2026-10-04'),
    (7,  5, '2026-10-04'),
    (11, 6, '2026-10-04'),
    (1,  2, '2026-10-05'),
    (5,  1, '2026-10-05');

-- 3. Verification
SHOW TABLES;

DESCRIBE products;

DESCRIBE sales;

SELECT * FROM products;

SELECT * FROM sales;

-- Expected row counts: products = 12, sales = 15
SELECT COUNT(*) AS total_products FROM products;

SELECT COUNT(*) AS total_sales FROM sales;
#|----------------------------------------------------------------|

# SESSION 2.

USE kirana_store_db;
Select 
	product_name as Item,
	category as Section,
    unit_price_inr as 'Price (Rs)'
    from products;
    
select 
		product_name,
        unit_price_inr * stock_qty as stock_value_inr,
        unit_price_inr * 1.05 as price_after_5pct_hike
        from products;

select * from sales;

#|--------------------------------------------------------|

# SESSION 3.

# Task 1.
select 
		product_name,
		category,
		stock_qty
		from products 
		where stock_qty < 20;

select 
      product_name,
      category,
      unit_price_inr
      from products
      where unit_price_inr >= 150;
 
 # Task 2.
 
 select * from products
 where (category = 'Snacks' or category = 'Oils')
 and unit_price_inr <= 200;
 
 select * from prodcuts
 where category = 'Snacks' 
 or category = 'Oil'
 and unit_price_inr <= 200; 
      
 # Task 3.
 
 SELECT * FROM sales
WHERE sale_date <> '2026-10-02'
AND quantity <> 1;
#|--------------------------------------------|

# SESSION 4.

# Task 1.

create database if not exists coaching_class_db;
use coaching_class_db;

CREATE TABLE IF NOT EXISTS class_marks (
    mark_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    batch VARCHAR(20),
    subject VARCHAR(30),
    marks_out_of_100 INT,
    attendance_pct INT,
    exam_date DATE
);

INSERT INTO class_marks
(mark_id, student_name, batch, subject, marks_out_of_100, attendance_pct, exam_date)
VALUES
(1, 'Aarav', 'Morning', 'Maths', 85, 95, '2026-09-05'),
(2, 'Aarav', 'Morning', 'Science', 78, 95, '2026-09-10'),
(3, 'Aarav', 'Morning', 'English', 82, 95, '2026-09-15'),

(4, 'Anisha', 'Morning', 'Maths', 92, 90, '2026-09-05'),
(5, 'Anisha', 'Morning', 'Science', 88, 90, '2026-09-10'),
(6, 'Anisha', 'Morning', 'English', 90, 90, '2026-09-15'),

(7, 'Rohan', 'Morning', 'Maths', 65, 85, '2026-09-05'),
(8, 'Rohan', 'Morning', 'Science', 72, 85, '2026-09-10'),
(9, 'Rohan', 'Morning', 'English', 68, 85, '2026-09-15'),

(10, 'Ashwin', 'Evening', 'Maths', 80, 92, '2026-09-05'),
(11, 'Ashwin', 'Evening', 'Science', 75, 92, '2026-09-10'),
(12, 'Ashwin', 'Evening', 'English', 85, 92, '2026-09-15'),

(13, 'Priya', 'Evening', 'Maths', 95, 98, '2026-09-05'),
(14, 'Priya', 'Evening', 'Science', 91, 98, '2026-09-10'),
(15, 'Priya', 'Evening', 'English', 94, 98, '2026-09-15'),

(16, 'Karan', 'Evening', 'Maths', 55, 70, '2026-09-05'),
(17, 'Karan', 'Evening', 'Science', 62, 70, '2026-09-10'),
(18, 'Karan', 'Evening', 'English', 58, 70, '2026-09-15'),

(19, 'Neha', 'Weekend', 'Maths', 88, 96, '2026-10-05'),
(20, 'Neha', 'Weekend', 'Science', 84, 96, '2026-10-10'),
(21, 'Neha', 'Weekend', 'English', 90, 96, '2026-10-15'),

(22, 'Vishal', 'Weekend', 'Maths', 45, 65, '2026-08-05'),
(23, 'Vishal', 'Weekend', 'Science', 55, 65, '2026-08-10'),
(24, 'Vishal', 'Weekend', 'English', 60, 65, '2026-08-15'),

(25, 'Meera', 'Weekend', 'Maths', 72, 88, '2026-10-05'),
(26, 'Meera', 'Weekend', 'Science', 78, 88, '2026-10-10'),
(27, 'Meera', 'Weekend', 'English', 75, 88, '2026-10-15'),

(28, 'Aditya', 'Weekend', 'Maths', 98, 97, '2026-08-05'),
(29, 'Aditya', 'Weekend', 'Science', 95, 97, '2026-08-10'),
(30, 'Aditya', 'Weekend', 'English', 96, 97, '2026-08-15');

SELECT * FROM class_marks;

SELECT COUNT(*) AS total_records
FROM class_marks;

# Task 2.

use coaching_class_db;

select 
		student_name,
        subject,
        marks_out_of_100
        from class_marks
        where student_name like 'A%'
        or student_name like '%sh%';
        
select 
		student_name,
        subject,
        marks_out_of_100
        from class_marks
        where student_name like'_____';

SELECT
    mark_id,
    student_name,
    marks_out_of_100
from class_marks
Where marks_out_of_100 BETWEEN 60 and 80
and exam_date BETWEEN '2026-09-01' and '2026-09-30';

SELECT
	student_name,
	batch,
	subject,
	marks_out_of_100
	from class_marks
	where subject IN ('Maths', 'Science')
	and batch IN ('Morning', 'Weekend')
	and marks_out_of_100 >= 75;


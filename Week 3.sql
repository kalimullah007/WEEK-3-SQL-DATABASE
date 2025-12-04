CREATE DATABASE week3_sql_task;
USE week3_sql_task;
-- Departments
CREATE TABLE departments (
  department_id INT PRIMARY KEY,
  department_name VARCHAR(50)
);
-- Employees
CREATE TABLE employees (
  emp_id INT PRIMARY KEY,
  name VARCHAR(50),
  department_id INT,
  salary DECIMAL(10,2),
  join_date DATE,
  FOREIGN KEY (department_id) REFERENCES departments(department_id)
);
-- Customers
CREATE TABLE customers (
  customer_id INT PRIMARY KEY,
  customer_name VARCHAR(100),
  city VARCHAR(50)
);
-- Orders
CREATE TABLE orders (
  order_id INT PRIMARY KEY,
  customer_id INT,
  product VARCHAR(100),
  revenue DECIMAL(10,2),
  order_date DATE,
  FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
-- Departments (4 rows)
INSERT INTO departments VALUES
(1,'Engineering'),
(2,'Sales'),
(3,'HR'),
(4,'Finance');
-- Employees (10 rows)
INSERT INTO employees VALUES
(1,'Rahul',1,75000,'2021-06-10'),
(2,'Sneha',2,62000,'2022-11-03'),
(3,'Amit',1,48000,'2024-02-10'),
(4,'Fatima',3,51000,'2020-09-20'),
(5,'Kumar',2,68000,'2019-12-01'),
(6,'Anita',4,72000,'2023-03-15'),
(7,'Deepak',1,59000,'2024-08-01'),
(8,'Nisha',2,66000,'2021-02-25'),
(9,'Sameer',4,80000,'2018-07-30'),
(10,'Rita',3,47000,'2022-05-12');
-- Customers (10 rows)
INSERT INTO customers VALUES
(1,'A-One Stores','Mumbai'),
(2,'Bright Mart','Delhi'),
(3,'City Traders','Bengaluru'),
(4,'Delta Retail','Hyderabad'),
(5,'Econo Shop','Chennai'),
(6,'FreshMart','Pune'),
(7,'GreenSide','Kolkata'),
(8,'HomeNeeds','Mumbai'),
(9,'IdealBuy','Delhi'),
(10,'JoyCorner','Bengaluru');
-- Orders (12 rows)
INSERT INTO orders VALUES
(101,1,'Laptop Model X',75000,'2024-11-01'),
(102,2,'Phone A1',32000,'2024-11-05'),
(103,3,'Headphones Z',2500,'2024-10-21'),
(104,4,'Monitor 24"',15000,'2024-09-10'),
(105,5,'Keyboard K',1200,'2024-08-03'),
(106,1,'Mouse M',800,'2024-07-20'),
(107,6,'Laptop Model X',75000,'2024-11-12'),
(108,7,'Phone A1',32000,'2024-11-13'),
(109,8,'Chair C',6000,'2024-04-22'),
(110,9,'Phone A1',32000,'2024-05-03'),
(111,10,'Monitor 24"',15000,'2024-06-11'),
(112,3,'Laptop Model X',75000,'2024-11-20');
-- SELECT + WHERE
SELECT name, salary FROM employees WHERE salary > 60000;

-- ORDER BY + LIMIT
SELECT name, salary FROM employees ORDER BY salary DESC LIMIT 5;

-- GROUP BY + HAVING
SELECT city, COUNT(*) AS customer_count
FROM customers
GROUP BY city
HAVING COUNT(*) >= 2;

-- DISTINCT
SELECT DISTINCT city FROM customers;
-- INNER JOIN: employee and dept names
SELECT e.name, d.department_name
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;
-- LEFT JOIN: customers and their orders (shows customers with 0 orders)
SELECT c.customer_name, o.order_id, o.product, o.revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
ORDER BY c.customer_name;
-- RIGHT JOIN (MySQL) - orders with customer info even if customer missing
SELECT o.order_id, c.customer_name, o.product
FROM orders o
RIGHT JOIN customers c ON o.customer_id = c.customer_id;
SELECT name, salary FROM employees ORDER BY salary DESC LIMIT 5;
SELECT city, COUNT(*) AS total_customers FROM customers GROUP BY city;
SELECT product, SUM(revenue) AS total_revenue
FROM orders
GROUP BY product
ORDER BY total_revenue DESC;
SELECT * FROM employees WHERE join_date > '2023-01-01';
SELECT c.customer_name, COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;
SELECT c.customer_name, COALESCE(SUM(o.revenue),0) AS total_revenue
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name
ORDER BY total_revenue DESC;
SELECT e.name, e.salary, d.department_name
FROM employees e
JOIN (
  SELECT department_id, AVG(salary) AS avg_salary
  FROM employees
  GROUP BY department_id
) avgd ON e.department_id = avgd.department_id
JOIN departments d ON e.department_id = d.department_id
WHERE e.salary > avgd.avg_salary;
SELECT * FROM orders ORDER BY revenue DESC LIMIT 1;
SELECT e.name, d.department_name
FROM employees e
LEFT JOIN departments d ON e.department_id = d.department_id;













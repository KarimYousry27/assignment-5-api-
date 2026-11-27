-- 1
SELECT product_id, SUM(amount) AS total_sales
FROM sales
GROUP BY product_id;

-- 2
SELECT Customer.customer_name, Orders.order_date
FROM Customer
JOIN Orders ON Customer.customer_id = Orders.customer_id;

-- 3
SELECT name 
FROM employees 
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 4
SELECT d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.department_id
GROUP BY d.department_id, d.department_name
HAVING COUNT(e.employee_id) > 3 AND AVG(e.salary) > 5000;

-- 5
SELECT Customer.customer_name, Orders.order_id
FROM Customer
LEFT JOIN Orders ON Customer.customer_id = Orders.customer_id;

-- 6
SELECT e.name, d.department_name, s.salary
FROM employees e
JOIN departments d ON e.department_id = d.department_id
JOIN Salaries s ON e.employee_id = s.employee_id;

-- 7 (SQL Table)
CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary DECIMAL(10, 2) NOT NULL,
    hire_date DATE NOT NULL
);
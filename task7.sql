-- Create database only if it doesn't exist
CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

-- Drop table if exists (for reruns)
DROP TABLE IF EXISTS employees;

-- Create sample table: employees
CREATE TABLE employees (
    emp_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10,2),
    hire_date DATE
);

-- Insert sample data
INSERT INTO employees (first_name, last_name, department, salary, hire_date) VALUES
('John', 'Doe', 'IT', 60000, '2020-05-12'),
('Jane', 'Smith', 'HR', 50000, '2021-03-20'),
('Mike', 'Brown', 'Finance', 75000, '2019-11-05'),
('Emily', 'Davis', 'IT', 80000, '2018-06-25'),
('David', 'Wilson', 'Finance', 70000, '2020-09-15');

-- Drop views if they exist (for reruns)
DROP VIEW IF EXISTS view_it_employees;
DROP VIEW IF EXISTS view_high_salary;
DROP VIEW IF EXISTS view_annual_salary;
DROP VIEW IF EXISTS view_finance_employees;

-- 1. Create a simple view for IT department employees
CREATE VIEW view_it_employees AS
SELECT emp_id, first_name, last_name, salary
FROM employees
WHERE department = 'IT';

-- 2. Create a view to show employees earning above 70,000
CREATE VIEW view_high_salary AS
SELECT emp_id, first_name, last_name, department, salary
FROM employees
WHERE salary > 70000;

-- 3. Create a view with calculated annual salary
CREATE VIEW view_annual_salary AS
SELECT emp_id, first_name, last_name, salary, (salary * 12) AS annual_salary
FROM employees;

-- 4. Create a view with WITH CHECK OPTION to ensure only Finance department employees are inserted
CREATE VIEW view_finance_employees AS
SELECT emp_id, first_name, last_name, department, salary
FROM employees
WHERE department = 'Finance'
WITH CHECK OPTION;

-- Usage examples:
SELECT * FROM view_it_employees;
SELECT * FROM view_high_salary;
SELECT * FROM view_annual_salary;
SELECT * FROM view_finance_employees;

-- Drop a view example:
-- DROP VIEW view_it_employees;
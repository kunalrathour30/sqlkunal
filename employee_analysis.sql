-- SQL Practice Project: Employee Database Management & Analysis
-- Database: MySQL

CREATE DATABASE IF NOT EXISTS company_db;
USE company_db;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    salary DECIMAL(10,2),
    city VARCHAR(50),
    joining_date DATE,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments VALUES
(1, 'IT'), (2, 'HR'), (3, 'Finance'), (4, 'Marketing');

INSERT INTO employees VALUES
(101, 'Aarav', 1, 60000, 'Delhi', '2023-01-15'),
(102, 'Priya', 2, 45000, 'Mumbai', '2022-06-10'),
(103, 'Rohan', 1, 75000, 'Pune', '2021-03-20'),
(104, 'Neha', 3, 55000, 'Delhi', '2023-08-01'),
(105, 'Kabir', 4, 40000, 'Chandigarh', '2024-02-12'),
(106, 'Ananya', 3, 65000, 'Mumbai', '2020-11-05'),
(107, 'Ishaan', 1, 75000, 'Delhi', '2022-09-18'),
(108, 'Meera', 2, 48000, 'Pune', '2024-01-25');

-- 1. Display all employees
SELECT * FROM employees;

-- 2. Employees earning more than 50000
SELECT * FROM employees WHERE salary > 50000;

-- 3. Sort employees by salary
SELECT * FROM employees ORDER BY salary DESC;

-- 4. Count employees in each department
SELECT department_id, COUNT(*) AS employee_count
FROM employees GROUP BY department_id;

-- 5. Average salary by department
SELECT department_id, AVG(salary) AS average_salary
FROM employees GROUP BY department_id;

-- 6. Departments with average salary above 50000
SELECT department_id, AVG(salary) AS average_salary
FROM employees GROUP BY department_id
HAVING AVG(salary) > 50000;

-- 7. Join employees with department names
SELECT e.employee_name, d.department_name, e.salary
FROM employees e
INNER JOIN departments d ON e.department_id = d.department_id;

-- 8. Employees earning the highest salary
SELECT * FROM employees
WHERE salary = (SELECT MAX(salary) FROM employees);

-- 9. Second highest distinct salary
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (SELECT MAX(salary) FROM employees);

-- 10. Employees earning above company average
SELECT employee_name, salary FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- 11. Count employees by city
SELECT city, COUNT(*) AS employee_count
FROM employees GROUP BY city
ORDER BY employee_count DESC;

-- 12. Employees who joined after 2023-01-01
SELECT employee_name, joining_date
FROM employees WHERE joining_date > '2023-01-01';

-- 13. Example UPDATE (uncomment to run)
-- UPDATE employees SET salary = 62000 WHERE employee_id = 101;

-- 14. Example DELETE (uncomment to run)
-- DELETE FROM employees WHERE employee_id = 108;

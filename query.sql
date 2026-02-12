/*
================================================================================

                       COMPLETE SQL LANGUAGE COURSE
                     BASIC → INTERMEDIATE → ADVANCED
                    (Learn by reading COMMENTS + CODE)

================================================================================
*/

-- =============================================================================
-- 1️⃣ DATABASE CREATION
-- =============================================================================

-- Create a new database
CREATE DATABASE company_db;

-- Use the database (MySQL)
USE company_db;

-- =============================================================================
-- 2️⃣ TABLE CREATION
-- =============================================================================

-- Create Employees table
CREATE TABLE employees (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10,2),
    join_date DATE
);

-- Create Departments table
CREATE TABLE departments (
    dept_id INT PRIMARY KEY AUTO_INCREMENT,
    dept_name VARCHAR(100) UNIQUE
);

-- =============================================================================
-- 3️⃣ INSERT DATA
-- =============================================================================

INSERT INTO departments (dept_name)
VALUES ('HR'), ('IT'), ('Finance');

INSERT INTO employees (name, age, department, salary, join_date)
VALUES 
('Bhanu', 25, 'IT', 50000.00, '2023-01-10'),
('Alex', 30, 'HR', 45000.00, '2022-06-15'),
('John', 28, 'Finance', 55000.00, '2021-03-20');

-- =============================================================================
-- 4️⃣ SELECT (READ DATA)
-- =============================================================================

-- Select all columns
SELECT * FROM employees;

-- Select specific columns
SELECT name, salary FROM employees;

-- WHERE condition
SELECT * FROM employees WHERE department = 'IT';

-- AND / OR
SELECT * FROM employees
WHERE salary > 45000 AND department = 'IT';

-- =============================================================================
-- 5️⃣ ORDER BY & LIMIT
-- =============================================================================

-- Order by salary descending
SELECT * FROM employees
ORDER BY salary DESC;

-- Limit results
SELECT * FROM employees
LIMIT 2;

-- =============================================================================
-- 6️⃣ UPDATE
-- =============================================================================

UPDATE employees
SET salary = 60000
WHERE name = 'Bhanu';

-- =============================================================================
-- 7️⃣ DELETE
-- =============================================================================

DELETE FROM employees
WHERE name = 'John';

-- =============================================================================
-- 8️⃣ AGGREGATE FUNCTIONS
-- =============================================================================

SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT AVG(salary) FROM employees;
SELECT MAX(salary) FROM employees;
SELECT MIN(salary) FROM employees;

-- GROUP BY
SELECT department, AVG(salary)
FROM employees
GROUP BY department;

-- HAVING
SELECT department, AVG(salary)
FROM employees
GROUP BY department
HAVING AVG(salary) > 45000;

-- =============================================================================
-- 9️⃣ JOINS
-- =============================================================================

-- Inner Join
SELECT e.name, d.dept_name
FROM employees e
INNER JOIN departments d
ON e.department = d.dept_name;

-- Left Join
SELECT e.name, d.dept_name
FROM employees e
LEFT JOIN departments d
ON e.department = d.dept_name;

-- =============================================================================
-- 🔟 CONSTRAINTS
-- =============================================================================

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE,
    password VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- =============================================================================
-- 1️⃣1️⃣ FOREIGN KEY
-- =============================================================================

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

-- =============================================================================
-- 1️⃣2️⃣ INDEX
-- =============================================================================

CREATE INDEX idx_salary ON employees(salary);

-- =============================================================================
-- 1️⃣3️⃣ SUBQUERIES
-- =============================================================================

-- Employees with salary above average
SELECT name, salary
FROM employees
WHERE salary > (SELECT AVG(salary) FROM employees);

-- =============================================================================
-- 1️⃣4️⃣ VIEW
-- =============================================================================

CREATE VIEW high_salary_employees AS
SELECT name, salary
FROM employees
WHERE salary > 50000;

SELECT * FROM high_salary_employees;

-- =============================================================================
-- 1️⃣5️⃣ STORED PROCEDURE (MySQL style)
-- =============================================================================

DELIMITER //

CREATE PROCEDURE get_employees()
BEGIN
    SELECT * FROM employees;
END //

DELIMITER ;

CALL get_employees();

-- =============================================================================
-- 1️⃣6️⃣ TRIGGER
-- =============================================================================

CREATE TABLE salary_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER before_salary_update
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    INSERT INTO salary_log(emp_id, old_salary, new_salary)
    VALUES (OLD.id, OLD.salary, NEW.salary);
END //

DELIMITER ;

-- =============================================================================
-- 1️⃣7️⃣ TRANSACTIONS
-- =============================================================================

START TRANSACTION;

UPDATE employees
SET salary = salary + 1000
WHERE department = 'IT';

ROLLBACK; -- Cancel changes
-- COMMIT; -- Save changes

-- =============================================================================
-- 1️⃣8️⃣ NORMALIZATION CONCEPT
-- =============================================================================
-- 1NF: Atomic values
-- 2NF: No partial dependency
-- 3NF: No transitive dependency

-- =============================================================================
-- 1️⃣9️⃣ ADVANCED QUERY (CASE)
-- =============================================================================

SELECT name,
CASE
    WHEN salary > 60000 THEN 'High'
    WHEN salary > 45000 THEN 'Medium'
    ELSE 'Low'
END AS salary_category
FROM employees;

-- =============================================================================
-- 2️⃣0️⃣ WINDOW FUNCTIONS (ADVANCED)
-- =============================================================================

SELECT name, salary,
RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;

-- =============================================================================
-- END
-- =============================================================================

-- DROP DATABASE company_db; -- Use carefully

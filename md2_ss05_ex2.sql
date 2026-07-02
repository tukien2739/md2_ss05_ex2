CREATE TABLE employees (
emp_id INT PRIMARY KEY,
full_name VARCHAR(255),
department VARCHAR(255),
salary DECIMAL(12, 2)
);
INSERT INTO employees(emp_id, full_name, department, salary) VALUES 
(1, 'Nguyen Van A', 'SALE', 12000000),
(2, 'Nguyen Van B', 'IT', 11000000),
(3, 'Le Thi C', 'HR', 13000000);


SELECT department, COUNT(*) AS emp_count 
FROM employees
GROUP BY department;

SELECT department, AVG(salary) AS avg_salary 
FROM employees GROUP BY department;

SELECT department , COUNT(*) AS emp_count
FROM employees GROUP BY department
HAVING COUNT(*) > 3;

SELECT department, AVG(salary)
FROM employees GROUP BY department HAVING AVG(salary) >12000000;


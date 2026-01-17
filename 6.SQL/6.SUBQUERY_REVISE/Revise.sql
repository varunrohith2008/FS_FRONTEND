CREATE DATABASE emp_info;
USE emp_info;
CREATE TABLE employee(
id INT PRIMARY KEY AUTO_INCREMENT,
user_id VARCHAR(5),
emp_name VARCHAR(30),
emp_age VARCHAR(30),
emp_dept VARCHAR(30),
emp_salary VARCHAR(30)
);
INSERT INTO employee (user_id, emp_name, emp_age, emp_dept, emp_salary)
VALUES
('E01', 'Tharun', '25', 'IT', '32000'),
('E02', 'Kavin', '27', 'HR', '28000'),
('E03', 'Suresh', '30', 'Finance', '45000'),
('E04', 'Meena', '24', 'Design', '30000'),
('E05', 'Karthik', '29', 'IT', '50000'),
('E06', 'Divya', '26', 'Marketing', '27000'),
('E07', 'Vignesh', '31', 'Watchmen', '40000'),
('E08', 'Lakshmi', '28', 'HR', '35000'),
('E09', 'Mani', '32', 'IT', '52000'),
('E10', 'Nisha', '23', 'Admin', '25000'),
('E11', 'Rahul', '27', 'TL', '26000'),
('E12', 'Jaya', '29', 'Finance', '47000');

ALTER TABLE employee MODIFY emp_age INT;
ALTER TABLE employee MODIFY emp_salary INT;

-- 1
SELECT emp_dept, COUNT(*) FROM employee GROUP BY emp_dept HAVING COUNT(*) > 2;

-- 2
SELECT emp_dept FROM employee GROUP BY emp_dept HAVING AVG(emp_salary) > 40000;

-- 3
SELECT emp_dept FROM employee GROUP BY emp_dept HAVING MAX(emp_salary) > 50000;

-- 4
SELECT emp_dept, SUM(emp_salary) FROM employee GROUP BY emp_dept HAVING SUM(emp_salary) > 100000;

-- 5
SELECT * FROM employee;

-- 6
SELECT emp_name FROM employee;

-- 7
SELECT AVG(emp_salary) AS avg_salary FROM employee;

-- 8
SELECT * FROM employee WHERE emp_salary > 50000;

-- 9
SELECT * FROM employee WHERE emp_dept = 'IT';

-- 10
SELECT * FROM employee WHERE emp_dept = 'HR' AND emp_age > 26 AND emp_salary > 28000;

-- 11
SELECT * FROM employee WHERE emp_name LIKE '%av%';

-- 12
SELECT * FROM employee ORDER BY emp_salary ASC;

-- 13
SELECT * FROM employee ORDER BY emp_salary DESC;

-- 14
SELECT * FROM employee LIMIT 8;

-- 15
SELECT DISTINCT emp_dept FROM employee;

-- 16
SELECT COUNT(DISTINCT emp_dept) AS tot_dept FROM employee;

-- 17
SELECT COUNT(emp_dept) AS tot_dept FROM employee GROUP BY emp_dept;

-- 18
SELECT AVG(emp_salary) AS tot_dept FROM employee GROUP BY emp_dept;

-- 19
SELECT SUM(emp_salary) AS tot_dept FROM employee GROUP BY emp_dept;

-- 20
SELECT MAX(emp_salary) AS tot_dept FROM employee GROUP BY emp_dept;

-- 21
SELECT emp_name, emp_age, COUNT(*) FROM employee GROUP BY emp_name, emp_age;

-- 22
SELECT emp_dept, COUNT(*) FROM employee GROUP BY emp_dept HAVING COUNT(*) > 2;

-- 23
SELECT emp_dept, SUM(emp_salary) FROM employee GROUP BY emp_dept HAVING SUM(emp_salary) > 50000;

-- 24
SELECT emp_dept, AVG(emp_salary) FROM employee GROUP BY emp_dept HAVING AVG(emp_salary) > 45000;

-- 25
SELECT emp_dept, COUNT(*) AS tot_employee, SUM(emp_salary) FROM employee GROUP BY emp_dept HAVING COUNT(*) > 2 AND SUM(emp_salary) > 50000;

-- 26
SELECT DISTINCT COUNT(emp_age), emp_dept, COUNT(*) FROM employee WHERE emp_age > 25 GROUP BY emp_dept HAVING COUNT(*) > 1 AND SUM(emp_age) > 18 ORDER BY emp_dept DESC;

-- 27
SELECT emp_age FROM employee GROUP BY emp_age ORDER BY emp_age DESC;

-- 28
SELECT emp_dept, COUNT(*), SUM(emp_salary) FROM employee WHERE emp_age > 25 GROUP BY emp_dept HAVING COUNT(*) > 1;

-- 29
SELECT DISTINCT emp_dept, emp_age FROM employee WHERE emp_age > 28;

-- 30
SELECT emp_dept, COUNT(*) AS tot_empl, SUM(emp_salary) AS tot_salary, MIN(emp_salary) AS min_sal, MAX(emp_salary) AS max_sal, AVG(emp_salary) AS avg_sal FROM employee GROUP BY emp_dept;

-- 31
SELECT * FROM employee WHERE (emp_age > 25 AND emp_dept = 'IT') OR (emp_age < 30 AND emp_dept = 'HR');

-- 32
SELECT DISTINCT emp_dept AS department, COUNT(*) AS total_employees, SUM(emp_salary) AS total_salary, AVG(emp_salary) AS average_salary, MAX(emp_salary) AS max_salary, MIN(emp_salary) AS min_salary
FROM employee WHERE emp_age > 25 GROUP BY emp_dept HAVING COUNT(*) > 1 AND SUM(emp_salary) > 10000  ORDER BY total_salary DESC LIMIT 5;
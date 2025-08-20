CREATE DATABASE works;
USE works;
CREATE TABLE employees
	(EmpId INT PRIMARY KEY ,
	EmpName VARCHAR(30),
	DeptId INT ,
	salary VARCHAR(30),
	HireDate DATE);
 
 ALTER TABLE employees
 MODIFY COLUMN salary INT;
 
CREATE TABLE department (DeptId INT PRIMARY KEY , DeptName VARCHAR(30));

ALTER TABLE employees 
ADD CONSTRAINT fk_dept
FOREIGN KEY(DeptId) REFERENCES department(DeptId);

INSERT INTO DEPARTMENT VALUES 
						(1,'HR'),
                        (2,'IT'),
                        (3,'Sales');
                        
INSERT INTO employees VALUES(101,'John',1,50000,'2018-02-12'),
							(102,'Alice',2,60000,'2019-07-10'),
                            (103,'Bob',1,55000,'2020-09-20'),
                            (104,'Carol',3,45000,'2017-09-20');
                            
-- 1
SELECT * FROM employees;
-- 2
SELECT EmpName , Salary FROM employees;
-- 3
SELECT EmpName FROM employees 
JOIN department ON employees.DeptId = department.DeptId
WHERE DeptName = 'IT';
-- 4
SELECT * FROM employees
WHERE Salary > 50000;
-- 5
SELECT * FROM employees 
WHERE HireDate < '2020-01-01';
-- 6
SELECT * FROM employees 
ORDER BY Salary DESC;
-- 7
SELECT COUNT(*) FROM employees;
-- 8
SELECT AVG(Salary) FROM employees;
-- 9
SELECT DeptId , MAX(Salary) 
FROM employees 
GROUP BY DeptId;
-- 10
SELECT DeptId , COUNT(*)
From employees
GROUP BY DeptId
HAVING COUNT(*) > 1;
-- 11
SELECT * FROM employees
WHERE EmpName LIKE 'A%';

-- 12
SELECT * FROM employees
WHERE Salary BETWEEN 45000 AND 60000;

-- 13
SELECT EmpName, DeptName
FROM employees
JOIN department ON employees.DeptId = department.DeptId;

-- 14
SELECT DeptId, COUNT(*) AS EmployeeCount
FROM employees
GROUP BY DeptId;

-- 15
SELECT EmpName, DeptName
FROM employees
LEFT JOIN department ON employees.DeptId = department.DeptId;
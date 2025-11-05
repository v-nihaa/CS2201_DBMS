CREATE DATABASE IF NOT EXISTS OperatorDemo;
-- output
-- 3	32	16:31:56	CREATE DATABASE IF NOT EXISTS OperatorDemo	1 row(s) affected	0.016 sec
USE OperatorDemo;
-- output
-- 3	33	16:31:56	USE OperatorDemo	0 row(s) affected	0.000 sec

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    Name VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    Department VARCHAR(50),
    HireDate DATE,
    Address VARCHAR(100)
);
-- output
-- 3	34	16:33:14	CREATE TABLE Employees (EmployeeID INT PRIMARY KEY AUTO_INCREMENT,Name VARCHAR(50),Age INT,Salary DECIMAL(10,2), Department VARCHAR(50),HireDate DATE,Address VARCHAR(100 )	0 row(s) affected	0.031 sec

CREATE TABLE Departments (
    DepartmentID INT PRIMARY KEY AUTO_INCREMENT,
    DepartmentName VARCHAR(50)
);
-- output
-- 3	35	16:34:15	CREATE TABLE Departments (DepartmentID INT PRIMARY KEY AUTO_INCREMENT,DepartmentName VARCHAR(50))	0 row(s) affected	0.015 sec

INSERT INTO Employees (Name, Age, Salary, Department, HireDate, Address) VALUES
('Alice', 28, 50000, 'HR', '2022-05-10', 'New York'),
('Bob', 35, 72000, 'IT', '2020-03-15', 'California'),
('Charlie', 24, 48000, 'Finance', '2021-07-20', NULL),
('David', 40, 90000, 'IT', '2018-09-25', 'Texas'),
('Eve', 31, 60000, 'HR', '2019-01-05', 'Chicago'),
('Frank', 22, 55000, 'Sales', '2023-02-11', 'Boston');
-- output
-- 3	36	16:35:04	INSERT INTO Employees (Name, Age, Salary, Department, HireDate, Address) VALUES ('Alice', 28, 50000, 'HR', '2022-05-10', 'New York'), ('Bob', 35, 72000, 'IT', '2020-03-15', 'California'), ('Charlie', 24, 48000, 'Finance', '2021-07-20', NULL), ('David', 40, 90000, 'IT', '2018-09-25', 'Texas'),('Eve', 31, 60000, 'HR', '2019-01-05', 'Chicago'), ('Frank', 22, 55000, 'Sales', '2023-02-11', 'Boston')	6 row(s) affected Records: 6  Duplicates: 0  Warnings: 0	0.016 sec

INSERT INTO Departments (DepartmentName) VALUES
('HR'), ('IT'), ('Finance'), ('Sales');
-- output
-- 3	37	16:36:10	INSERT INTO Departments (DepartmentName) VALUES ('HR'), ('IT'), ('Finance'), ('Sales')	4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.000 sec

SELECT 
    Name, 
    Salary,
    Salary + (Salary * 0.10) AS SalaryWithBonus
FROM Employees;
-- output
-- NAME     SALARY         SALARYBONUS
-- Alice	50000.00	    55000.0000
-- Bob	    72000.00	    79200.0000
-- Charlie	48000.00	    52800.0000
-- David	90000.00	    99000.0000
-- Eve	    60000.00	    66000.0000
-- Frank	55000.00	   60500.0000

SELECT 
    Name, 
    Salary, 
    Salary - (Salary * 0.15) AS SalaryAfterTax
FROM Employees;
-- output
-- Name   salary      salarytax
-- Alice   50000.00	  42500.0000
-- Bob	   72000.00	  61200.0000
-- Charlie 48000.00	  40800.0000
-- David   90000.00	  76500.0000
-- Eve	   60000.00	  51000.0000
-- Frank   55000.00	  46750.0000

SELECT 
    Name, 
    Salary,
    Salary * 12 AS YearlySalary
FROM Employees;
-- output
-- Name    salary       yearlysalary
-- Alice	50000.00	600000.00
-- Bob	    72000.00	864000.00
-- Charlie	48000.00	576000.00
-- David	90000.00	1080000.00
-- Eve	    60000.00	720000.00
-- Frank	55000.00	660000.00

SELECT 
    Name, 
    Age,
    Age % 5 AS AgeRemainder
FROM Employees;
-- output
-- Name   Age   Agereminder
-- Alice	28	3
-- Bob	    35	0
-- Charlie	24	4
-- David	40	0
-- Eve	    31	1
-- Frank	22	2

SELECT * 
FROM Employees
WHERE Age > 30 AND Salary > 50000;
-- output
-- EmID  Name  Age  Salary     Dept  HireData    Address
-- 2	Bob	   35	72000.00	IT	 2020-03-15	 California
-- 4	David  40	90000.00	IT	 2018-09-25	 Texas
-- 5	Eve	   31	60000.00	HR	 2019-01-05	 Chicago

SELECT * 
FROM Employees
WHERE Department = 'HR' OR Salary > 70000;
-- output
-- EmID  Name  Age  Salary     Dept  HireData    Address
-- 1	Alice	28	50000.00	HR	2022-05-10	New York
-- 2	Bob	    35	72000.00	IT	2020-03-15	California
-- 4	David	40	90000.00	IT	2018-09-25	Texas
-- 5	Eve	    31	60000.00	HR	2019-01-05	Chicago
SELECT * 
FROM Employees
WHERE NOT Address = 'New York';
-- output
-- EmID  Name  Age  Salary     Dept   HireData      Address
-- 2	Bob	   35	72000.00	IT	  2020-03-15	California
-- 4	David	40	90000.00	IT	  2018-09-25	Texas
-- 5	Eve	    31	60000.00	HR	  2019-01-05	Chicago
-- 6	Frank	22	55000.00	Sales 2023-02-11	Boston

SELECT * 
FROM Employees
WHERE Salary = 60000;
-- output
-- EmID  Name  Age  Salary     Dept   HireData      Address
-- 5	Eve	   31	60000.00	HR	  2019-01-05	Chicago

SELECT * 
FROM Employees
WHERE Department <> 'IT';
-- output
-- EmID  Name  Age  Salary     Dept      HireData       Address
-- 1	Alice	28	50000.00	HR	     2022-05-10  	New York
-- 3	Charlie	24	48000.00	Finance	 2021-07-20	    Null
-- 5	Eve	    31	60000.00	HR	     2019-01-05 	Chicago
-- 6	Frank	22	55000.00	Sales	 2023-02-11	    Boston

SELECT * 
FROM Employees
WHERE Age < 25 AND Salary > 50000;
-- output
-- EmID  Name  Age  Salary     Dept   HireData      Address
-- 6	Frank	22	55000.00	Sales	2023-02-11	Boston

SELECT * 
FROM Employees
WHERE Age BETWEEN 25 AND 35;
-- output
-- EmID  Name  Age  Salary     Dept      HireData       Address
-- 1	Alice	28	50000.00	HR	     2022-05-10	    New York
-- 2	Bob	    35	72000.00	IT       2020-03-15	    California
-- 5	Eve	    31	60000.00	HR	     2019-01-05	    Chicago

SELECT * 
FROM Employees
WHERE Department IN ('HR', 'IT', 'Finance');
-- output
-- EmID  Name  Age  Salary     Dept      HireData       Address
-- 1	Alice	28	50000.00	HR	    2022-05-10	New York
-- 2	Bob	    35	72000.00	IT	    2020-03-15	California
-- 3	Charlie	24	48000.00	Finance	2021-07-20	 Null
-- 4	David	40	90000.00	IT	    2018-09-25	Texas
-- 5	Eve	    31	60000.00	HR	    2019-01-05	Chicago

SELECT * 
FROM Employees
WHERE Name LIKE 'A%';
-- output
-- EmID  Name  Age  Salary     Dept      HireData       Address
-- -- 1	Alice	28	50000.00	HR	     2022-05-10	    New York

SELECT * 
FROM Employees
WHERE Address IS NULL;
-- output
-- EmID  Name  Age  Salary     Dept      HireData       Address
-- 3	Charlie	24	48000.00   Finance	  2021-07-20	Null

CREATE TABLE Employees2022 AS 
SELECT EmployeeID, Name, Department FROM Employees;
-- output
-- 3	52	16:58:38	CREATE TABLE Employees2022 AS  SELECT EmployeeID, Name, Department FROM Employees	6 row(s) affected Records: 6  Duplicates: 0  Warnings: 0	0.047 sec

CREATE TABLE Employees2023 AS 
SELECT EmployeeID, Name, Department FROM Employees;
-- output
-- 3	54	16:59:35	CREATE TABLE Employees2023 AS SELECT EmployeeID, Name, Department FROM Employees	6 row(s) affected Records: 6  Duplicates: 0  Warnings: 0	0.047 sec

INSERT INTO Employees2023 VALUES (999, 'Grace', 'IT');
-- output
-- 3	55	17:00:00	INSERT INTO Employees2023 VALUES (999, 'Grace', 'IT')	1 row(s) affected	0.015 sec

SELECT Name, Department FROM Employees2023 WHERE Department = 'HR'
UNION
SELECT Name, Department FROM Employees2022 WHERE Department = 'HR';
-- output
-- Name   Department
-- Alice	HR
-- Eve	    HR

SELECT e1.Name, e1.Department
FROM Employees2022 e1
INNER JOIN Employees2023 e2 ON e1.Name = e2.Name AND e1.Department = e2.Department
WHERE e1.Department = 'IT';
-- output
-- Name    Department
-- Bob	   IT
-- David	IT

SELECT e1.Name, e1.Department
FROM Employees2023 e1
LEFT JOIN Employees2022 e2 ON e1.Name = e2.Name AND e1.Department = e2.Department
WHERE e2.Name IS NULL;
-- output
-- Name     Department
-- Grace	IT
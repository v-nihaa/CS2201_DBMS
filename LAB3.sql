CREATE DATABASE TechSolutions;
-- output
-- 3	2	15:45:11	CREATE DATABASE TechSolutions	1 row(s) affected	0.015 sec 

USE TechSolutions;
-- output
-- 3	3	15:45:11	USE TechSolutions	0 row(s) affected	0.000 sec

CREATE TABLE Employees (
    EmployeeID INT PRIMARY KEY AUTO_INCREMENT,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Salary DECIMAL(10, 2),
    BirthDate DATE,
    HireDate DATE
);
-- output
-- 3	4	15:45:18	CREATE TABLE Employees (EmployeeID INT PRIMARY KEY AUTO_INCREMENT,FirstName VARCHAR(50),LastName VARCHAR(50),Salary DECIMAL(10, 2),BirthDate DATE,HireDate DATE)	0 row(s) affected	0.031 sec

INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES
('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'),
('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'),
('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25'),
('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15');
-- output
-- 3	5	15:45:24	INSERT INTO Employees (FirstName, LastName, Salary, BirthDate, HireDate) VALUES ('John', 'Doe', 55000.30, '1985-06-15', '2010-01-20'), ('Jane', 'Smith', 65000.50, '1990-08-22', '2012-07-10'), ('Alice', 'Johnson', 72000.10, '1982-11-30', '2015-05-25') ('Bob', 'Brown', 48000.90, '1978-03-12', '2018-09-15')	4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.015 sec

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    OrderDate DATE,
    TotalAmount DECIMAL(10, 2),
    EmployeeID INT,
    FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID)
);
-- output
-- 3	7	15:45:57	CREATE TABLE Orders (OrderID INT PRIMARY KEY AUTO_INCREMENT,OrderDate DATE,TotalAmount DECIMAL(10, 2),EmployeeID INT, FOREIGN KEY (EmployeeID) REFERENCES Employees(EmployeeID))	0 row(s) affected	0.047 sec

INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES
('2024-07-15', 250.00, 1),
('2024-08-10', 175.50, 2),
('2024-09-01', 300.00, 3),
('2024-09-10', 450.75, 1),
('2024-08-25', 123.40, 4);
-- output
-- 3	8	15:46:02	INSERT INTO Orders (OrderDate, TotalAmount, EmployeeID) VALUES ('2024-07-15', 250.00, 1), ('2024-08-10', 175.50, 2),('2024-09-01', 300.00, 3), ('2024-09-10', 450.75, 1), ('2024-08-25', 123.40, 4)	5 row(s) affected Records: 5  Duplicates: 0  Warnings: 0	0.000 sec

SELECT EmployeeID, FirstName, LastName, Salary, ROUND(Salary) AS RoundedSalary
FROM Employees;
-- output
-- 3	9	15:46:12	SELECT EmployeeID, FirstName, LastName, Salary, ROUND(Salary) AS RoundedSalary FROM Employees LIMIT 0, 1000	4 row(s) returned	0.015 sec / 0.000 sec
-- 1	John	Doe	55000.30	55000
-- 2	Jane	Smith	65000.50	65001
-- 3	Alice	Johnson	72000.10	72000
-- 4	Bob	Brown	48000.90	48001

SELECT EmployeeID, Salary, ABS(Salary) AS AbsoluteSalary
FROM Employees;
-- output
-- 3	10	15:46:47	SELECT EmployeeID, Salary, ABS(Salary) AS AbsoluteSalary FROM Employees LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec
--  1	55000.30	55000.30
-- 2	65000.50	65000.50
-- 3	72000.10	72000.10
-- 4	48000.90	48000.90

SELECT OrderID, TotalAmount, CEIL(TotalAmount) AS CeilingAmount
FROM Orders;
-- output
-- 3	11	15:47:44	SELECT OrderID, TotalAmount, CEIL(TotalAmount) AS CeilingAmount FROM Orders LIMIT 0, 1000	5 row(s) returned	0.000 sec / 0.000 sec
-- 0ID  TA      CA
-- 1	250.00	250
-- 2	175.50	176
-- 3	300.00	300
-- 4	450.75	451
-- 5	123.40	124
SELECT COUNT(*) AS TotalEmployees FROM Employees;
-- output
-- 3	12	15:48:05	SELECT COUNT(*) AS TotalEmployees FROM Employees LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
-- 4
SELECT SUM(Salary) AS TotalSalaryExpense FROM Employees;
-- output
-- 3	13	15:48:16	SELECT SUM(Salary) AS TotalSalaryExpense FROM Employees LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
-- 240001.80

SELECT AVG(TotalAmount) AS AverageOrderAmount FROM Orders;
-- output
-- 3	14	15:48:27	SELECT AVG(TotalAmount) AS AverageOrderAmount FROM Orders LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
-- 259.930000

SELECT MAX(Salary) AS HighestSalary, MIN(Salary) AS LowestSalary FROM Employees;
-- output
-- 3	15	15:48:36	SELECT MAX(Salary) AS HighestSalary, MIN(Salary) AS LowestSalary FROM Employees LIMIT 0, 1000	1 row(s) returned	0.000 sec / 0.000 sec
-- HS 72000.10	LS 48000.90

SELECT FirstName, UPPER(FirstName) AS UpperCaseName, LOWER(FirstName) AS LowerCaseName
FROM Employees;
-- output
-- 3	16	15:48:48	SELECT FirstName, UPPER(FirstName) AS UpperCaseName, LOWER(FirstName) AS LowerCaseName FROM Employees LIMIT 0, 1000	4 row(s) returned	0.015 sec / 0.000 sec
-- John	JOHN john
-- Jane JANE jane 
-- Alice ALICE alice 
-- Bob	BOB	bob

SELECT CONCAT(FirstName, ' ', LastName) AS FullName
FROM Employees;
-- output
-- 3	17	15:49:05	SELECT CONCAT(FirstName, ' ', LastName) AS FullName FROM Employees LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec
-- John Doe Jane Smith Alice Johnson Bob Brown

SELECT FirstName, SUBSTRING(FirstName, 1, 3) AS FirstThreeLetters
FROM Employees;
-- output
-- 3	18	15:49:11	SELECT FirstName, SUBSTRING(FirstName, 1, 3) AS FirstThreeLetters FROM Employees LIMIT 0, 1000	4 row(s) returned	0.000 sec / 0.000 sec
-- John	Joh ,Jane	Jan,Alice	Ali,Bob	Bob
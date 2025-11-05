CREATE DATABASE IF NOT EXISTS JoinsDemo;
USE JoinsDemo;
-- output
-- 3	60	17:10:27	CREATE DATABASE IF NOT EXISTS JoinsDemo	1 row(s) affected	0.000 sec
-- 3	61	17:10:27	USE JoinsDemo	0 row(s) affected	0.015 sec

CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50)
);
-- output 
-- 3	62	17:10:59	CREATE TABLE Customers (customer_id INT PRIMARY KEY,customer_name VARCHAR(50),city VARCHAR(50))	0 row(s) affected	0.032 sec

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product_name VARCHAR(50),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES Customers(customer_id)
);
-- output 
-- 3	63	17:12:31	CREATE TABLE Orders (order_id INT PRIMARY KEY,customer_id INT,product_name VARCHAR(50),order_date DATE,FOREIGN KEY (customer_id) REFERENCES Customers(customer_id))	0 row(s) affected	0.047 sec

INSERT INTO Customers (customer_id, customer_name, city) VALUES
(1, 'A', 'Bangalore'),
(2, 'B', 'Delhi'),
(3, 'C', 'Mumbai'),
(4, 'D', 'Chennai');
-- output 
-- 3	64	17:13:10	INSERT INTO Customers (customer_id, customer_name, city) VALUE  (1, 'A', 'Bangalore'), (2, 'B', 'Delhi'),(3, 'C', 'Mumbai'),(4, 'D', 'Chennai')	4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.000 sec

INSERT INTO Orders (order_id, customer_id, product_name, order_date) VALUES
(101, 1, 'Laptop', '2023-12-15'),
(102, 2, 'Smartphone', '2024-01-10'),
(103, 1, 'Headphones', '2024-02-20'),
(104, 3, 'Tablet', '2024-03-05');
-- output 
-- 3	65	17:14:19	INSERT INTO Orders (order_id, customer_id, product_name, order_date) VALUES (101, 1, 'Laptop', '2023-12-15'), (102, 2, 'Smartphone', '2024-01-10'), (103, 1, 'Headphones', '2024-02-20'), (104, 3, 'Tablet', '2024-03-05')	4 row(s) affected Records: 4  Duplicates: 0  Warnings: 0	0.000 sec

SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.product_name,
    o.order_date
FROM Customers c
INNER JOIN Orders o ON c.customer_id = o.customer_id
WHERE c.city = 'Bangalore';
-- output 
-- cusID  cusName  City  OrderId  ProName       OrderDate
-- 1	    A	Bangalore	101	  Laptop	    2023-12-15
-- 1	   A	Bangalore	103	  Headphones	2024-02-20

SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.product_name,
    o.order_date
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id;
-- output 
-- cusID  cusName  City     OrderId     ProName       OrderDate
-- 1	    A	   Bangalore	101	    Laptop	    2023-12-15
-- 1	    A	   Bangalore	103	    Headphones	2024-02-20
-- 2	    B	   Delhi	    102	    Smartphone	2024-01-10
-- 3	    C	   Mumbai	    104	    Tablet	    2024-03-05
-- 4	    D	   Chennai		Null 	Null        Null

SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.product_name,
    o.order_date
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;
-- output 
-- cusID  cusName  City         OrderId     ProName       OrderDate
-- 1	    A	   Bangalore	101	        Laptop	      2023-12-15
-- 2	    B	   Delhi	    102	        Smartphone	  2024-01-10
-- 1	    A	   Bangalore	103	        Headphones	 2024-02-20
-- 3	    C	   Mumbai	    104	        Tablet	     2024-03-05

SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.product_name,
    o.order_date
FROM Customers c
LEFT JOIN Orders o ON c.customer_id = o.customer_id
		
UNION

SELECT 
    c.customer_id,
    c.customer_name,
    c.city,
    o.order_id,
    o.product_name,
    o.order_date
FROM Customers c
RIGHT JOIN Orders o ON c.customer_id = o.customer_id;
-- output 
-- cusID  cusName  City         OrderId     ProName       OrderDate
-- 1	   A	   Bangalore	103	        Headphones	   2024-02-20
-- 1	   A	   Bangalore	101	        Laptop	       2023-12-15
-- 2	   B	   Delhi	    102	        Smartphone	   2024-01-10
-- 3	   C	  Mumbai	    104	        Tablet	       2024-03-05
-- 4	   D	  Chennai		Null	    Null           Null

SELECT 
    customer_id,
    customer_name,
    city,
    order_id,
    product_name,
    order_date
FROM Customers
NATURAL JOIN Orders;
-- output 
-- cusID  cusName  City         OrderId     ProName       OrderDate
--  1	   A	   Bangalore	101	         Laptop	       2023-12-15
--  2	   B	   Delhi	    102	         Smartphone	   2024-01-10
--  1	   A	   Bangalore	103	         Headphones	   2024-02-20
--  3	   C	   Mumbai	    104	         Tablet	       2024-03-05
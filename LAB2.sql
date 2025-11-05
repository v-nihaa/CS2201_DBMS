
CREATE DATABASE IF NOT EXISTS library_db;
-- output
-- 3	2	10:29:20	CREATE DATABASE library_db	1 row(s) affected	0.000 sec

USE library_db;
-- output
-- 3	3	10:29:24	USE library_db	0 row(s) affected	0.000 sec

CREATE TABLE Books (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    author VARCHAR(100),
    published_year YEAR,
    available_copies INT,
    total_copies INT,
    genre VARCHAR(50),
    ISBN VARCHAR(20) UNIQUE,
    CHECK (available_copies <= total_copies)
);
-- output
-- 3	4	10:29:30	CREATE TABLE Books (book_id INT PRIMARY KEY AUTO_INCREMENT,title VARCHAR(100) NOT NULL,author VARCHAR(100),published_year YEAR,available_copies INT,total_copies INT,genre VARCHAR(50),ISBN VARCHAR(20) UNIQUE,CHECK (available_copies <= total_copies))	0 row(s) affected	0.047 sec


CREATE TABLE Members (
    member_id INT PRIMARY KEY AUTO_INCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    membership_date DATE,
    membership_type VARCHAR(20),
    email VARCHAR(100),
    phone_number VARCHAR(20),
    address VARCHAR(200)
);
-- output
-- 3	5	10:29:37	CREATE TABLE Members (member_id INT PRIMARY KEY AUTO_INCREMENT,first_name VARCHAR(50) NOT NULL,last_name VARCHAR(50) NOT NULL,membership_date DATE,membership_type VARCHAR(20),email VARCHAR(100) UNIQUE,phone_number VARCHAR(15),address VARCHAR(255) )	0 row(s) affected	0.015 sec

INSERT INTO Books (title, author, published_year, available_copies, total_copies, genre, ISBN)
VALUES ('1984_The Black Swan', 'George Orwell', 1949, 4, 4, 'Fiction', '9780451524935');
-- output
-- 3	6	10:33:29	INSERT INTO Books (title, author, published_year, available_copies, total_copies, genre, ISBN)VALUES ('1984_The Black Swan', 'George Orwell', 1949, 4, 4, 'Fiction', '9780451524935')	1 row(s) affected	0.000 sec

INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address)
VALUES 
('David', 'Lee', '2024-04-15', 'Platinum', 'david.lee@example.com', '9876543210', '123 Green Street, Boston'),
('Emma', 'Wilson', '2024-05-22', 'Silver', 'emma.wilson@example.com', '8765432109', '456 Blue Avenue, Chicago');
-- output
-- 3	7	10:33:37	INSERT INTO Members (first_name, last_name, membership_date, membership_type, email, phone_number, address) VALUES ('David', 'Lee', '2024-04-15', 'Platinum', 'david.lee@example.com', '9876543210', '123 Green Street, Boston'),('Emma', 'Wilson', '2024-05-22', 'Silver', 'emma.wilson@example.com', '8765432109', '456 Blue Avenue, Chicago')	2 row(s) affectedRecords: 2  Duplicates: 0  Warnings: 0	0.015 sec

SET SQL_SAFE_UPDATES = 0;
-- output
-- 3	10	10:36:26	SET SQL_SAFE_UPDATES = 0	0 row(s) affected	0.000 sec

UPDATE Books
SET available_copies = available_copies + 2, total_copies = total_copies + 2
WHERE title = '1984_The Black Swan';
-- output
-- 3	11	10:36:34	UPDATE Books SET available_copies = available_copies + 2, total_copies = total_copies + 2 WHERE title = '1984_The Black Swan'	1 row(s) affected Rows matched: 1  Changed: 1  Warnings: 0	0.000 sec

UPDATE Members
SET membership_type = 'Gold'
WHERE first_name = 'Emma' AND last_name = 'Wilson';
-- output
-- 3	12	10:36:40	UPDATE Members SET membership_type = 'Gold' WHERE first_name = 'Emma' AND last_name = 'Wilson'	1 row(s) affected Rows matched: 1  Changed: 1  Warnings: 0	0.015 sec

DELETE FROM Books
WHERE title = '1984_The Black Swan';
-- output
-- 3	13	10:36:45	DELETE FROM Books WHERE title = '1984_The Black Swan'	1 row(s) affected	0.016 sec

DELETE FROM Members
WHERE first_name = 'David' AND last_name = 'Lee';
-- output
-- 3	14	10:36:51	DELETE FROM Members WHERE first_name = 'David' AND last_name = 'Lee'	1 row(s) affected	0.015 sec

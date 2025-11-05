CREATE DATABASE university_db;
-- output
-- 3	1	06:10:07	CREATE DATABASE university_db	1 row(s) affected	0.000 sec
USE university_db;
-- output
-- 3	2	06:10:24	USE university_db	0 row(s) affected	0.000 sec

CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Email VARCHAR(100) UNIQUE,
    DateOfBirth DATE
);
-- output
-- 3	3	06:11:18	CREATE TABLE Students (StudentID INT PRIMARY KEY,FirstName VARCHAR(50),LastName VARCHAR(50),Email VARCHAR(100) UNIQUE,DateOfBirth DATE )	0 row(s) affected	0.031 sec

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(100),
    Credits INT
);
-- output
-- 3	4	06:14:01	CREATE TABLE Courses (CourseID INT PRIMARY KEY,CourseName VARCHAR(100),Credits INT)	0 row(s) affected	0.031 sec

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT,
    EnrollmentDate DATE,
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);
-- output
-- 3	5	06:15:23	CREATE TABLE Enrollments (EnrollmentID INT PRIMARY KEY,StudentID INT,CourseID INT,EnrollmentDate DATE,FOREIGN KEY (StudentID) REFERENCES Students(StudentID),FOREIGN KEY (CourseID) REFERENCES Courses(CourseID))	0 row(s) affected	0.032 sec

ALTER TABLE Students
ADD PhoneNumber VARCHAR(15);
-- output
-- 3	6	06:16:44	ALTER TABLE Students ADD PhoneNumber VARCHAR(15)	0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.046 sec

ALTER TABLE Courses
MODIFY Credits DECIMAL(4,2);

-- output
-- 3	7	06:17:37	ALTER TABLE Courses MODIFY Credits DECIMAL(4,2)	0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.063 sec

ALTER TABLE Enrollments
ADD CONSTRAINT unique_enrollment UNIQUE (StudentID, CourseID);

-- output
-- 3	8	06:19:59	ALTER TABLE Enrollments ADD CONSTRAINT unique_enrollment UNIQUE (StudentID, CourseID)	0 row(s) affected Records: 0  Duplicates: 0  Warnings: 0	0.016 sec

DROP TABLE Enrollments;
-- output
-- 3	9	06:22:20	DROP TABLE Enrollments	0 row(s) affected	0.016 sec

DROP TABLE Courses;

-- output
-- 3	10	06:23:20	DROP TABLE Courses	0 row(s) affected	0.032 sec
-- Create Database
CREATE DATABASE CollegeDB;
USE CollegeDB;

-- Department Table
CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

-- Student Table
CREATE TABLE Student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- Course Table
CREATE TABLE Course (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    credits INT
);

-- Enrollment Table
CREATE TABLE Enrollment (
    enroll_id INT PRIMARY KEY,
    student_id INT,
    course_id INT,
    semester VARCHAR(20),
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id)
);

-- Insert Departments
INSERT INTO Department VALUES
(101,'Computer Science'),
(102,'Electronics'),
(103,'Mechanical');

-- Insert Students
INSERT INTO Student VALUES
(1,'Rahul',20,'Male',101),
(2,'Sneha',21,'Female',102),
(3,'Amit',22,'Male',103),
(4,'Priya',20,'Female',101);

-- Insert Courses
INSERT INTO Course VALUES
(201,'Database Management',4),
(202,'Operating Systems',3),
(203,'Microprocessors',4);

-- Insert Enrollment
INSERT INTO Enrollment VALUES
(1,1,201,'Sem-5','A'),
(2,2,203,'Sem-5','B+'),
(3,3,202,'Sem-5','A+'),
(4,4,201,'Sem-5','A');
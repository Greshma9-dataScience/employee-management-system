-- Create Database

CREATE DATABASE employee_db;

USE employee_db;


-- Create Departments Table

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50)
);


-- Create Employees Table

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    salary DECIMAL(10,2),
    department_id INT,
    joining_date DATE,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);


-- Insert Departments

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Finance'),
(4, 'Marketing');


-- Insert Employees

INSERT INTO employees VALUES
(101, 'Greshma', 22, 'Female', 45000, 2, '2025-01-10'),
(102, 'Rahul', 25, 'Male', 55000, 1, '2024-08-15'),
(103, 'Anjali', 24, 'Female', 60000, 3, '2023-12-20'),
(104, 'Kiran', 28, 'Male', 70000, 2, '2022-06-18'),
(105, 'Sneha', 23, 'Female', 50000, 4, '2024-02-05');


-- Display Data

SELECT * FROM departments;


SELECT * FROM employees;

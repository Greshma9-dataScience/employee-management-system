

1️⃣ Create an Index

Improve query performance.

CREATE INDEX idx_department
ON employees(department_id);


---

2️⃣ Create Another Index

CREATE INDEX idx_salary
ON employees(salary);


---

3️⃣ HR Salary Report

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees,
    AVG(e.salary) AS average_salary,
    MAX(e.salary) AS highest_salary,
    MIN(e.salary) AS lowest_salary,
    SUM(e.salary) AS total_salary
FROM employees e
JOIN departments d
ON e.department_id = d.department_id
GROUP BY d.department_name;


---

4️⃣ Top 3 Highest Paid Employees

SELECT
    employee_name,
    salary
FROM employees
ORDER BY salary DESC
LIMIT 3;


---

5️⃣ Employees Above Company Average Salary

SELECT
    employee_name,
    salary
FROM employees
WHERE salary >
(
    SELECT AVG(salary)
    FROM employees
);


---

6️⃣ Department-wise Salary Ranking

SELECT
    e.employee_name,
    d.department_name,
    e.salary,
    DENSE_RANK() OVER(
        PARTITION BY e.department_id
        ORDER BY e.salary DESC
    ) AS salary_rank
FROM employees e
JOIN departments d
ON e.department_id = d.department_id;


---

7️⃣ Employee Experience Report

SELECT
    employee_name,
    joining_date,
    TIMESTAMPDIFF(YEAR, joining_date, CURDATE()) AS experience_years
FROM employees;



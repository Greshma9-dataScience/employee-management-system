--1️⃣ Create an Employee Log Table
CREATE TABLE employee_logs (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT,
    action_type VARCHAR(50),
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

--2️⃣ Create a Trigger

Whenever a new employee is inserted, a log entry will be created automatically.

DELIMITER //

CREATE TRIGGER after_employee_insert
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employee_logs(employee_id, action_type)
    VALUES (NEW.employee_id, 'Employee Added');
END //

DELIMITER ;

--3️⃣ Test the Trigger
INSERT INTO employees
(employee_id, employee_name, department_id, salary, joining_date)
VALUES
(111, 'Rohit', 2, 65000, '2025-07-01');

--Check the logs:

SELECT * FROM employee_logs;

--4️⃣ Transactions

Start a transaction.

START TRANSACTION;

--5️⃣ Update Salary
UPDATE employees
SET salary = salary + 5000
WHERE employee_id = 101;

--6️⃣ Savepoint
SAVEPOINT salary_update;

--7️⃣ Another Update
UPDATE employees
SET salary = salary + 2000
WHERE employee_id = 102;

--8️⃣ Rollback to Savepoint
ROLLBACK TO salary_update;

--9️⃣ Commit
COMMIT;

--🔟 Verify the Data
SELECT
    employee_id,
    employee_name,
    salary
FROM employees;

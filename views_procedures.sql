--create a view
create view employee_detailes as
select
e.employee_id,
e.employee_name,
d.department_name,
e.salary,
e.joining_date
from employees e
join departments d
on e.department_id = d.department_id;

--running view

select * from employee_detailes;


 --2 create a stored procedures
--display all employees

delimiter//
  
create procedure GetAllEmployees()
begin
select * from employees;
end//
delimiter;

--Run
call GetAllEmployees();

--3 stored procedures with parameter
--display an employee by id

delimiter//
create procedure GetEmployeeById(in empid int)
begin 
select * from employees
where employee_id = empid;
end//
delimeter;

--run
call GetEmployeeById(101);

--4 - Row_number()

select employee_name,
salary,
row_number() over(order by salary desc) as row_number
from employees;

--5 - rank()

select 
  employee_name,
  salary,
  rank() over (order by salary desc) as salary_dense
  from employees;


--6 - Dense_rank()

select 
employee_name,
salary,
dense_rank() over (order by salary desc) as dense_rank
from employees;
🏆 Practice Challenge

/*Write a query to display:

Employee Name
Department Name
Salary Rank

(Hint: Use JOIN + DENSE_RANK().)*/
  
select 
e.employee_name,
d.department_name,
dense_rank() over(order by salary desc) as salary_rank
from employees e join departments d on e.department_id = d.department_id;

/*Question:
Display:

Employee Name
Department Name
Salary
Average Salary of the Employee's Department*/

select
e.employee_name,
d.department_name,
salary,
avg(salary)over(partition by department_id) as Department_avg_sal 
  from
employees e join departments d on e.department_id = d.department_id;

/*Write a query to display:

Employee Name
Department Name
Salary
Highest Salary in that Department
Salary Rank within that Department
*/

select
e.employee_name,
d.department_name,
e.salary,
max(e.salary)over(partition by e.department_id) as dept_highest_salary,
dense_rank()over(partition by e.department_id
  order by e.salary desc) as dept_sal_rank
from employees e join departments d on e.department_id = d.department_id;

/*Write one query that displays:

Employee Name
Department Name
Salary
Department Average Salary
Department Highest Salary
Salary Rank
Previous Employee Salary (LAG)
Next Employee Salary (LEAD)*/

select
e.employee_name,
d.department_name,
e.salary,
avg(e.salary)over(partition by e.department_id) as dept_avg_sal,
max(e.salary)over(partition by e.department_id) as dept_high_sal,
min(e.salary)over(partition by e.department_id) as dept_low_sal,
sum(e.salary)over(order by e.salary rows between unbounded preceding and current row) as running_total_salary,
dense_rank()over(partition by e.department_id order by e.salary desc) as sal_rank,
lag(e.salary,1)over(order by e.salary) as backward_sal,
lead(e.salary,1)over(order by e.salary) as forward_sal,
(e.salary-avg(e.salary)over(partition by e.department_id)) as diff_of_sal_avg_sal
from employees e join departments d on e.department_id = d.department_id;

/*Now try writing a query that shows:

Employee Name
Department Name
Salary
Department Average Salary
Salary Rank
Percentage of Total Company Salary*/

select 
e.employee_name,
d.department_name,
e.salary,
avg(e.salary)over(partition by e.department_id order by e.salary) as dept_avg_sal,
dense_rank()over(partition by e.department_id  order by e.salary desc) as sal_rank,
((e.salary * 100.0)/sum(e.salary)over()) as salary_percentage 
from employees e join departments d on e.department_id = d.department_id;

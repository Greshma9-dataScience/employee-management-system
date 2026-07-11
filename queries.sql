select * from departments;
select * from employees;

-- 1 -Display all employees with deaprtment name

select
e.employee_id,
e.employee_name,
d.department_name,
e.salary
from employees e
inner join departments d
on e.department_id = d.department_id;

-- 2- Employees with salary Greater than 50,000

select * from employees
  where salary > 50000;

-- 3- Average Salary by Department

select d.department_name,
AVG(e.salary) as average_salary
from employees e
join departments d
on e.department_id = d.department_id
group by d.department_name;

--4 -Highest paid employees

select * from employees
order by salary desc
limit 1;

-- 5 - count employees in each department

select d.department_name,
count(e.employee_id)as total_employees
from departments d
left join employees e
on d.department_id = e.department_id
group by d.department_name;

--6 - Department-wise Total Salary

select
d.department_name,
sum(e.salary) as total_salary
from employees e
join department_id = d.department_id
group by d.department_name;

--7 - Employees joined after 2024
select 
employee_name,
joining_date
from employees
where joining_date > '2024-01-01';

--8 - employees ordered by salary

select
employee_name,
salary
from employees
order by salary desc;

--9 - employees in the it department

select 
e.employee_name,
d.department_name
from employees e
join departments d
on e.department_id = d.department_id
where d.department_name = 'IT';

--10 - Highest salary in each department

select 
d.department_name,
max(e.salary) as highest_salary
from employees e
join departments d
on e.department_id = d.department_id
group by d.department_name;

--11- Lowest salary in each department

select
d.department_name,
min(e.salary) as lowest_salary
from employees e
join deparrtments d
on e.department_id = d.department_id
group by d.department_name;

--12 - employees earning above Average salary

select 
employee_name,
salary
from employees
where salary>
(select avg(salary)
  from employees
  );

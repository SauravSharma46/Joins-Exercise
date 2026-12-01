create database if not exists join_practice;
use join_practice;
create table departments(
    department_id int primary key,
    department_name varchar(50),
    location varchar(50)
);

create table employees(
    employee_id int primary key,
    employee_name varchar(50),
    department_id int,
    salary decimal(10,2),
    manager_id int,
    foreign key(department_id) references departments(department_id),
    foreign key(manager_id) references employees(employee_id)
);

insert into departments(department_id, department_name, location)
values
(10, 'IT', 'Noida'),
(20, 'HR', 'Delhi'),
(30, 'Sales', 'Noida'),
(40, 'Finance', 'Delhi'),
(50, 'Marketing', 'Gurugram');

insert into employees(employee_id, employee_name, department_id, salary, manager_id)
values 
(101, 'Amit', 10, 65000, NULL),
(102, 'Neha', 10, 50000, 101),
(103, 'Ravi', 20, 45000, NULL),
(104, 'Priya', 20, 55000, 103),
(105, 'Karan', 30, 40000, NULL),
(106, 'Simran', NULL, 35000, 101),
(107, 'Anjali', 10, 65000, 101),
(108, 'Vikram', NULL, 42000, NULL);

-- 01. HR wants employees who belong to department. Display their names and department names.
select employees.employee_name, departments.department_name
from employees
inner join departments
  on employees.department_id = departments.department_id;

-- 02. HR wants every employee, including those without a department.
select employees.employee_name, departments.department_name
from employees
left join departments
  on employees.department_id = departments.department_id;

-- 03. Management wants every department, including empty departments, with employees names.
select  d.department_name, e.employee_name
from departments d
right join employees e
  on d.department_id = e.department_id; 

-- 04. Find employees who have not been assigned any department.
select e.employee_name
from employees e
left join departments d 
  on e.department_id = d.department_id 
where e.department_id is null;
 
-- 05. Find departments that have no employees.
select d.department_name
from departments d
left join employees e
  on d.department_id = e.department_id
where e.department_id is null; 

-- 06. Find employees working in Noida-based departments.
select e.employee_name , d.location
from employees e
inner join departments d
  on e.department_id = d.department_id 
where d.location = 'Noida';

-- 07. Find IT employees earning more than 55,000.
select e.employee_name, d.department_name, e.salary
from employees e
left join departments d
  on e.department_id = d.department_id
where d.department_name = 'IT' and e.salary > 55000 ;

-- 08. Show employees names, department names and salaries, highest salary first.
select e.employee_name, d.department_name, e.salary
from employees e
left join departments d
  on e.department_id = d.department_id
order by e.salary desc;

-- 09. Display every possible employee-department pairing for a planing exercise.
select e.employee_name, d.department_name
from employees e
cross join departments d;

-- 10. Show all employees and departments, including unmatched records on both sides.
select  e.employee_name, d.department_name
from employees e
left join departments d 
  on e.department_id = d.department_id 
union
select  e.employee_name, d.department_name
from departments d
right join employees e
  on e.department_id = d.department_id; 

-- 11. Count employees in each department, including empty departments.
select d.department_name, count(employee_id)
from employees e
left join departments d
  on e.department_id = d.department_id
group by d.department_name;

-- 12. Calculate each department's total salary expense, showing zero for empty departments.
select d.department_name, sum(salary) as total_salary_expense
from employees e
right join departments d
  on e.department_id = d.department_id
group by d.department_name; 

-- 13. Find departments with at least two employees.
select d.department_name, count(employee_id) as total_employees
from employees e
left join departments d 
  on e.department_id = d.department_id
group by d.department_name
having count(employee_id) >= 2; 

-- 14. Find the average salary for each department with employees.
select d.department_name, avg(e.salary) as average_salary
from departments d
left join employees e 
  on d.department_id = e.department_id
group by department_name;

-- 15. Find the highest-paid employee(s) in each department, including ties.
select e.employee_name, d.department_name, e.salary
from employees e
left join departments d 
  on e.department_id = d.department_id
where (e.department_id, e.salary) in 
      (select department_id, max(salary)
      from  employees 
      group by department_id 
);

-- 16. Find employees earning more than their department average.
select e.employee_name, d.department_name, e.salary
from employees e
left join departments d
  on e.department_id = d.department_id
where (e.department_id, e.salary) in
      (select department_id, avg(salary)
      from employees e
      where department_id = e.department_id
      group by department_id); 
      
-- 17. Display every employee with their manager name, including employees without a manager.
select e.employee_id, 
       e.employee_name,
       m.manager_id,
       m.employee_name as manager_name
from employees e
left join employees m 
  on e.manager_id = m.manager_id;
      
-- 18. Find pairs of employees working in the same department without duplicate or reversed pairs.
select 
    e1.employee_name as employee_1,
    e2.employee_name as employee_2,
    e1.department_id
from employees e1
left join employees e2
  on e1.department_id = e2.department_id
  and e1.employee_id < e2.employee_id;

-- 19.  Show all departments and only employees earning over 50,000 retaining departments with no qualifying employee.
select d.department_name, e.employee_name, e.salary
from employees e 
left join departments d
  on e.department_id = d.department_id
  and salary > 50000;

-- 20. Find managers with at least two direct reports.
select
    m.employee_id as manager_id, 
    m.employee_name as manager_name,
    count(e.employee_id) as direct_reports
from employees e
left join employees m
   on m.employee_id = e.manager_id
group by manager_id, manager_name
having count(m.employee_id) >= 2;

-- Alternate method without using joins operations.

select 
    manager_id,
    count(employee_id) as direct_reports_count
from employees
group by manager_id
having count(employee_id) >= 2;

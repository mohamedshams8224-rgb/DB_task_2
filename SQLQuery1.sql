create database CompanyDB 
use CompanyDB
go
create schema Sales
go

create sequence Sales.employee_sequence
as int
start with 0
increment by  1 ;

create table Sales.employees(
	employee_id int default (next value for Sales.employee_sequence) ,
	first_name varchar(20),
	last_name varchar(20)  ,
	salary decimal 
)
alter table Sales.employees 
add hire_date Date ;

alter table Sales.employees
alter column  first_name varchar(20) not null ;

alter table Sales.employees
alter column  last_name varchar(20) not null 

alter table Sales.employees
add constraint ck_employees_salary check (salary > 0) ;



-- DATA MANIPULATION Exercises:
select * 
from Sales.employees

-- Retrieve only the "first_name" and "last_name" columns from the "employees" table.
select first_name , last_name
from Sales.employees

--Retrieve "full name" as a one column from "first_name" and "last_name" columns from the "employees" table.

select first_name +' '+ last_name as full_name
from Sales.employees

-- Show the average salary of all employees. (Use AVG() function)
select avg(salary) as average_salary
from Sales.employees

-- Select employees whose salary is greater than 50000.
select * 
from Sales.employees
where salary > 5000

--Retrieve employees hired in the year 2020.
SELECT *
FROM Sales.employees
WHERE YEAR(hire_date) = 2020;

--List employees whose last names start with 'S'
select *
from Sales.employees
where last_name like 'S%'

--Display the top 10 highest-paid employees.
select *
from Sales.employees
order by salary desc 
offset 0 rows
fetch next 10 rows only 

--Find employees with salaries between 40000 and 60000.
select *
from Sales.employees
where salary between 40000 and 60000

--Show employees with names containing the substring 'man'.
select * 
from Sales.employees
where first_name like '%man%' ;
--List employees with salaries in descending order
select * 
from Sales.employees 
order by salary desc ;

-- Retrieve employees hired between '2020-01-01' and '2021-01-01'.
SELECT *
FROM Sales.employees
WHERE hire_date >= '2020-01-01'
  AND hire_date <  '2021-01-01'
ORDER BY hire_date;

--Show the first 5 employees ordered by "last_name" in ascending order.
select *
from Sales.employees
order by last_name asc
offset 0 rows 
fetch next 5 rows only

--Display employees with a salary greater than 55000 and hired in 2020.
select *
from Sales.employees
where salary > 55000 and year(hire_date) = 2020 ;

--Select employees whose first name is 'John' or 'Jane'.
select *
from Sales.employees
where first_name = 'john' or first_name = 'jane'

--Retrieve employees with a salary greater than the average salary.
select *
from Sales.employees
where salary >  (select avg(salary) from Sales.employees)

--Display the 3rd to 7th highest-paid employees. (Use OFFSET and FETCH)
select *
from Sales.employees
order by salary desc
offset 2 rows 
fetch next 5 rows only

--List employees hired after '2021-01-01' in alphabetical order.
select *
from Sales.employees
where YEAR(hire_date) > 2021

--Retrieve employees with a salary > 50000 and last name not starting with 'A'.
select *
from Sales.employees
where salary > 50000 and last_name  not like 'A%'

--Display employees with a salary that is not NULL.
select *
from Sales.employees
where salary <> null 

--Show employees with names containing 'e' or 'i' and a salary > 45000.
select *
from Sales.employees
where salary > 45000 and (first_name + ' ' + last_name like '%[ei]%')




--JOIN-RELATED EXERCISES : 
create table Sales.department (
	department_id int primary key , 
	department_name varchar(20) , 
	manager_id int foreign key references Sales.employees(employee_id)
)
alter table Sales.employees
alter column employee_id int not null ;
alter table Sales.employees
add constraint pk_employees_id primary key(employee_id) ; 

alter table Sales.employees
add department_id int foreign key references Sales.department(department_id) ;

select first_name + ' ' + last_name as fullname , department_name
from Sales.employees as e
join Sales.department as d on e.employee_id = d.department_id ;

--Retrieve employees who don’t belong to any department (Use LEFT JOIN and check for NULL).

select first_name + ' ' + last_name as fullname , department_name
from Sales.employees as e
left join Sales.department as d on e.employee_id = d.department_id ;

--Show all departments and their employee count (Use JOIN and GROUP BY).
select d.department_name , count(e.employee_id)
from Sales.employees as e
right join Sales.department as d
on e.employee_id = d.department_id
group by d.department_name

--Retrieve the highest-paid employee in each department (Use JOIN and MAX(salary)).
select max(e.salary) , d.department_name
from Sales.department as d
join Sales.employees as e
on d.department_id = e.employee_id
group by d.department_name
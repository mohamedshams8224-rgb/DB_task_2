create database advanced_task
use advanced_task
go
create schema task_schema 
go

-- create table emplyees
create table task_schema.Employees (
	id int primary key identity ,
	first_name nvarchar(20) , 
	last_name nvarchar(20) ,
	salary decimal 
)
insert into task_schema.Employees (first_name , last_name ,salary)
values
	('mohamed' , 'mohamed' , 9000),
	('ghada','ahmed',25000),
	('salma','salama',50000);

-- create stored procedure 
go
create procedure sp_GetAllEmployees
as begin 
select *
from task_schema.Employees
end 
go

execute sp_GetAllEmployees 

-- parameter for procedure
go
create procedure sp_GetHighSalaryEmployees (@minSalary as int)
as begin 
select *
from task_schema.Employees
where salary > @minSalary 
end 
go
execute sp_GetHighSalaryEmployees @minSalary = 20000 ;

-- add employee
go
alter procedure sp_AddEmployee (@first_name as Nvarchar(20) , @last_name as nvarchar(20) , @salary as decimal)
as begin 
insert into task_schema.Employees (first_name , last_name , salary)
	values 
		(@first_name , @last_name , @salary ) ;
end
go
execute sp_AddEmployee 'ali' , 'alaa' , 31000 ;

--Create a table EmployeeLog(Id, EmployeeId, Action, ActionDate).
 create table task_schema.EmployeeLog (
	id int primary key identity ,
	employeeId int ,
	action varchar(20) ,
	actionDate datetime2 
 )

 --create trigger
 go
 create trigger task_schema.employee_trigger 
 on task_schema.Employees
 after insert 
 as begin 
	insert into task_schema.EmployeeLog
	(
		employeeId ,
		action ,
		actionDate
	)
	select
		i.id ,
		'INS' , 
		GETDATE()
	from inserted as i
 end
 go
 --insert into table and look at trigger table 
 execute sp_AddEmployee 'hamada' , 'safy' , 63000 ;
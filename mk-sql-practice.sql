-- 1. Create Tables
create table Department(
  dept_id int primary key, 
  dept_name varchar(50), 
  dept_location varchar(50)
);

create table Employee(
  emp_id int primary key,
  emp_name varchar(50),
  email varchar(100) unique,
  salary int,
  dept_id int,
  foreign key(dept_id) references Department(dept_id)
);

-- 2. Insert
insert into Department(dept_id, dept_name, dept_location) values(1, 'Finance', 'Kovai');
insert into Department(dept_id, dept_name, dept_location) values(2, 'IT', 'Chennai');
insert into Department(dept_id, dept_name, dept_location) values(3, 'HR', 'Nellai');
insert into Department(dept_id, dept_name, dept_location) values(4, 'Marketing', 'Madurai');

insert into employee(emp_id, emp_name, email, salary, dept_id)
values(1, 'Henry', 'henry@gmail.com', 45000, 1);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(2, 'John', 'john@gmail.com', 55000, 2);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(3, 'Ada', 'ada@gmail.com', 35000, 3);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(4, 'Arthur', 'arthur@gmail.com', 60000, 1);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(5, 'Finn', 'finn@gmail.com', 40000, 2);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(6, 'Grace', 'grace@gmail.com', 75000, 3);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(7, 'Polly', 'polly@gmail.com', 50000, 4);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(8, 'Alfie', 'alfie@gmail.com', 65000, 1);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(9, 'Kimber', 'kimber@gmail.com', 30000, 4);
insert into employee(emp_id, emp_name, email, salary, dept_id)
values(10, 'Thomas', 'thomas@gmail.com', 85000, 2);


-- 3. Select
select * from Department;
select * from Employee;

-- 4. Filter Data
-- Comparision Operators
select * from Employee where salary > 50000;
select emp_name from Employee where salary  != 85000;
select * from employee where dept_id = 1;
-- Logical Operators
select * from Employee;
select * from Employee where salary > 50000 or dept_id = 2;
select * from Employee where not salary > 50000;

-- 5. Special Filters
select * from Employee;
select * from Employee where dept_id in (1, 2);
select * from Employee where salary between 40000 and 50000;
select * from Employee where emp_name like '_e_ry';

-- 6. Distinct
select * from Employee;
select distinct dept_id from Employee;

-- 7. Sorting
select * from Employee;
select * from Employee order by dept_id, salary asc;
select * from Employee order by salary desc limit 3;

-- 8. Update
select * from Employee;
update Employee set salary  = 31000 where emp_name = 'Kimber';
select * from Employee;

-- 9. Delete
select * from Employee;
delete from Employee where emp_name = 'Ada';
select * from Employee;

delete from Employee where dept_id = 1;
select * from Employee;

truncate table Employee;
select * from Employee;

-- drop table Employee;
select * from Employee;

-- 10. Aggregate Functions
select * from Employee;
select count(*) as total_no_of_employees from Employee;
select sum(salary) as total_salary from Employee;
select avg(salary) as average_salary from Employee;
select max(salary) as max_salary from Employee;
select min(salary) as min_salary from Employee;

-- 11 . Group by
select * from Employee;
select sum(salary) from Employee group by dept_id;
select dept_id, sum(salary) from Employee group by dept_id;
select dept_id, sum(salary) from Employee group by dept_id having sum(salary) > 100000;
select dept_id, sum(salary) as total_salary from Employee where dept_id = 1 group by dept_id having total_salary > 100000;


CREATE DATABASE OfficeDB;
use OfficeDB;
CREATE TABLE employees(
employeeID int primary key,
employeename varchar(60),
department varchar(30),
city varchar(30),
age int,
salary int,
experience int
);
SHOW tables;
describe employees;
insert into employees
(employeeid,employeename,department,city,age,salary,experience)
values
(101, 'rahul', 'hr','ballia','29','19000',2),
(102, 'kajal','it','varanasi','20','24000',3),
(103, 'sunny', 'bussiness m','gurgaon','17','21000',4),
(104, 'rishabh','manager','gurgaon', '19','39000',3);
select * from employees;
select *
from employees
WHERE city='gurgaon';
select *
from employees
where salary >20000;
select *
from employees
where salary <30000;
select *
from employees
where department = 'it';
select *
from employees
where age <18;
select *
from employees
where city = 'varanasi'
or city = 'gurgaon';
select *
from employees
where department = 'it'
and salary >20000;
select*
from employees
where salary between 20000 and 40000;
use officedb;
select* from employees;
select*
from employees
where salary between 20000 and 40000;
select*
from employees
where department in ('it','hr');
select*
from employees
where employeename like 'R%';
select*
from employees
where not department = 'it';
select*
from employees
where salary between 20000 and 35000;
select*
from employees
where department in('hr','manager');
select*
from employees
where employeename like 'r%';
select*
from employees
WHERE Not department = 'it';
update employees
set salary = 43000
where employeeid = 102;
use officedb;
UPDATE employees
set salary = 43000
where employeeid = 101;
Select* from employees;
use officedb;
update employees
set city = 'pryagraj'
where employeeid = 101;
select* from employees;
select distinct city
from employees;
select distinct department
from employees;
select*
from employees
limit 1;
select*
from employees
where city ='ballia';
insert into employees
(employeeid, employeename, department, city, age, salary, experience)
values
(105, 'ankit dubey', 'it', 'pryagraj','22',28000,2);
select* from employees;
use officedb;
select * from employees;
select sum(salary) from employees;
select count(*) from employees;
select avg(salary) from employees;
select min(salary) from employees;
select max(salary) from employees;
select department, count(*)
from employees
group by department;
select department, sum(salary)
from employees
group by department;
select department, avg(salary)
from employees
group by department;
select department, count(*)
from employees
group by department;
select city, sum(salary)
from employees
group by city;
select department, avg(salary)
from employees
group by department;
select city, min(salary)
from employees
group by city;
select department, count(*)
from employees
group by department
having count(*) >1;
select *
from employees
where employeeid = 101;
select *
from employees
where salary> 30000;





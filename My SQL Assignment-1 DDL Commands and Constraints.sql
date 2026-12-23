create database employee;
use employee;

create table departments(
     department_id int primary key auto_increment unique,
     department_name varchar(100) not null unique);
     
create table location(
     location_id int primary key auto_increment,
     location varchar(30));
     
create table employees(
     employee_id int primary key,
     employee_name varchar(50) not null,
     gender enum("M","F"),
     age int check(age >= 18),
     hire_date date,
     designation varchar(100),
     department_id int,             -- 1  2  3
     location_id int,
     salary decimal(10,2) default 15000,
     foreign key(department_id) references departments(department_id),
     foreign key(location_id) references location(location_id));
   
alter table employees add column email varchar(255);
alter table employees modify column designation text;

alter table employees drop column age; 
alter table employees rename column hire_date to date_of_joining;

rename table departments to departments_info;
rename table location to locations;

truncate table employees;
drop table employees;
drop database employee;
alter table departments_info drop column department_name; 

select * from departments_info;
alter table departments_info add column department_name varchar(100) not null unique;

alter table locations drop column location;
alter table locations add column location varchar(30) not null unique;

alter table employees drop column employee_id;
alter table employees add column employee_id int primary key not null unique;

alter table employees drop column employee_name;
alter table employees add column employee_name varchar(50) not null;

alter table employees drop column gender;
alter table employees add column gender enum("M","F");

alter table employees add column age int check(age >= 18);

alter table employees drop column date_of_joining;
alter table employees add column hire_date date;

CREATE DATABASE employee;

-- select current dataase
USE employee;

SHOW databases;

-- Create a Department
-- Syntax 
-- CREATE TABLE table_name(col1_name datatype constraint,
-- col2_name data_type .......);

-- primary key :- Unique and not null
CREATE TABLE department(
dept_id int primary key,
dept_name varchar(20),
location varchar(30));

-- to see tables in database
SHOW tables;

-- to see structure of table
DESC department;

-- create emp table
-- emp_id varchar(5),name varchar(20),email_id varchar(50),
-- age int ,salary decimal(10,2)

CREATE TABLE emp(
emp_id varchar(5),
name varchar(20),
email varchar(50),
age int,
salary decimal(10,2)
);

desc emp;

-- 

CREATE table emp1(
emp_id varchar(5) primary key,
name varchar(30) not null,
email varchar(50) unique,
salary decimal(10,2) DEFAULT 25000,
age int check(age >=18),
dept_id int,
foreign key(dept_id)
REFERENCES department(dept_id));

desc emp1;

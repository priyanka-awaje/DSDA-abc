-- How to add constraints,column,modify existing column or constraint
-- after creation of table

CREATE TABLE emp_info
(id int,
name varchar(20));

show tables;

desc emp_info;

-- Alter with change is used to change existing column name
-- change name column to ename
-- ALTER TABLE table_name 
-- CHANGE old_column_name new_column_name data type;

ALTER TABLE emp_info change name ename varchar(20);

desc emp_info;

-- Alter with ADD is used to add new column to existing table
-- ADD age column
-- BY default column will be added at the end

ALTER TABLE emp_info ADD age int;

desc emp_info;

-- ADD address column after ename column 
ALTER TABLE emp_info add address varchar(50) after ename;

-- ADD multiple columns phone number and email

ALTER TABLE emp_info add phone varchar(10),add email varchar(30);

-- change datatype of column phone from varchar to bigint

-- to update exisitng table data type and size we use alter with modify

ALTER TABLE emp_info modify phone bigint;

desc emp_info;

ALTER TABLE emp_info modify address varchar(100);

-- alter with drop is used to remove column from existing table.
ALTER table emp_info DROP id;

desc emp_info;

-- ADD column id as first ccolumn
ALTER TABLE emp_info add id int first;


-- ---------------ADD the CONSTRAINTs to existing Table ----------
-- How to add primary key after creation of table
-- add primary key to id column

-- ALTER TABLE emp_info ADD id int primary key;

ALTER TABLE emp_info ADD constraint id_pk primary key(id);

desc emp_info;

-- add unique key to phone
ALTER TABLE emp_info add constraint phone_uk UNIQUE(phone);

-- make ename column as not null
ALTER TABLE emp_info modify ename varchar(50) not null;

-- add salary column
ALTER TABLE emp_info ADD salary decimal(10,2);

desc emp_info;

-- CHECK constaint on salary column
ALTER TABLE emp_info ADD constraint  salary_chk check (salary>20000);

-- default address=mumbai
ALTER TABLE emp_info
ALTER address SET default "Mumbai";

-- foreign key
-- Create dept table with dept_id ,dept_name columns
CREATE TABLE dept (
dept_id int primary key,
dept_name varchar(10));

desc dept;

-- ADD dept_id column in emp_info

ALTER TABLE emp_info add dept_id int;

desc emp_info;

ALTER TABLE emp_info ADD constraint dept_id_fk
foreign key(dept_id)
references dept(dept_id);

-- ---------DROP constraints -----------------------
ALTER TABLE emp_info drop primary key;

ALTER TABLE emp_info
ALTER address DROP default;

desc emp_info;

ALTER TABLE emp_info DROP INDEX phone_uk;

ALTER TABLE emp_info drop foreign key dept_id_fk;

ALTER TABLE emp_info drop check salary_chk;











CREATE DATABASE windows_fun_demo;

USE windows_fun_demo;

CREATE TABLE sales(
    sales_employee VARCHAR(50) NOT NULL,
    fiscal_year INT NOT NULL,
    sale DECIMAL(14,2) NOT NULL,
    PRIMARY KEY(sales_employee,fiscal_year)
);

INSERT INTO sales(sales_employee,fiscal_year,sale)
VALUES('Bob',2016,100),
      ('Bob',2017,150),
      ('Bob',2018,200),
      ('Alice',2016,150),
      ('Alice',2017,100),
      ('Alice',2018,200),
       ('John',2016,200),
      ('John',2017,150),
      ('John',2018,250);

SELECT * FROM sales;

-- 
CREATE TABLE sales(
    sales_employee VARCHAR(50) NOT NULL,
    fiscal_year INT NOT NULL,
    sale DECIMAL(14,2) NOT NULL,
    PRIMARY KEY(sales_employee,fiscal_year)
);

INSERT INTO sales(sales_employee,fiscal_year,sale)
VALUES('Bob',2016,100),
      ('Bob',2017,150),
      ('Bob',2018,200),
      ('Alice',2016,150),
      ('Alice',2017,100),
      ('Alice',2018,200),
       ('John',2016,200),
      ('John',2017,150),
      ('John',2018,250);

SELECT * FROM sales;

select fiscal_year,(sale) from sales;

-- fiscal year
select sale,fiscal_year,sum(sale) 
from sales
group by fiscal_year;


-- Windows Function
select sales_employee,sale,fiscal_year,sum(sale)
over()
from sales;

select sales_employee,sale,fiscal_year,sum(sale)
over(partition by fiscal_year)
from sales;

select sales_employee,sale,fiscal_year,sum(sale)
over(partition by sales_employee)
from sales;

select sales_employee,sale,fiscal_year,sum(sale)
over(order by sale) as total_sales
from sales;

select sales_employee,fiscal_year,sale,sum(sale)
over(partition by fiscal_year) 
as total_sales
from sales
order by fiscal_year desc;

-- row_number
select sales_employee,fiscal_year,sale,row_number()
OVER()
from sales;

select sales_employee,fiscal_year,sale,row_number()
OVER(order by sale)
from sales;

select sales_employee,fiscal_year,sale,row_number()
OVER(order by sale DESC) as row_num
from sales;

select sales_employee,fiscal_year,sale,row_number()
OVER(partition by fiscal_year) as row_num
from sales;

select sales_employee,fiscal_year,sale,row_number()
OVER(partition by fiscal_year order by sale) as row_num
from sales;

-- rank()
select sales_employee,fiscal_year,sale,rank()
OVER()
from sales;

select sales_employee,fiscal_year,sale,rank()
OVER(partition by fiscal_year order by sale)
from sales;

select * from accounts;

select accountid,accounttype,balance,rank()
OVER(partition by accounttype order by balance)
from accounts;

-- lag 
select accountid,accounttype,balance,lag(balance)
OVER()
from accounts;

select accountid,accounttype,balance,lag(balance)
OVER(partition by AccountType)
from accounts;

-- lead
select accountid,accounttype,balance,lead(balance)
OVER()
from accounts;

-- nth_value
select accountid,accounttype,balance,nth_value(balance,2)
OVER()
from accounts;

select accountid,accounttype,balance,nth_value(balance,2)
OVER(order by balance)
from accounts;

select accountid,accounttype,balance,nth_value(AccountID,5)
OVER(order by balance DESC)
from accounts;

select accountid,accounttype,balance,nth_value(AccountID,5)
OVER(partition by AccountType order by balance DESC)
from accounts;
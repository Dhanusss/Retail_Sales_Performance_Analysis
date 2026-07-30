--Database Setup

create database retail_sales_dashboard;
use retail_sales_dashboard;

--Database Setup Conformation

select count(*) as total_rows
from daily_sales;
select * from daily_sales;
select ach from daily_sales;
select date,day,ach from daily_sales;
select * from daily_sales limit 5;

--Filtering

select
date,ach
from daily_sales
where ach>50000;

--Aggregation

select date,ach
from daily_sales
order by ach desc;
select sum(ach) from daily_sales;
select avg(ach) from daily_sales;	
select max(ach) from daily_sales;
select min(ach) from daily_sales;
select sum(inv) from daily_sales;
select count(*) As total_rows from daily_sales;

--Where Clause

select date,ach from daily_sales where ach > 30000;

--Where with AND Clause

Select date,ach,footfall from daily_sales where ach > 30000 and footfall > 20;
select date, ach, inv from daily_sales where ach >=30000 and ach <= 45000;

--Where with AND, Between Clause

select date, ach, inv from daily_sales where ach between 30000 and 45000;
select * from daily_Sales where inv between 5 and 10;
select * from daily_sales where ach > 20000;
select * from daily_sales where ach >= 50000;
select date, day, ach from daily_sales where footfall > 20;
select * from daily_sales where ach > 30000 and inv between 8 and 15;

--Order By with limit Clause

select	date,ach from daily_sales order By ach desc;
select	date,ach from daily_sales order By ach desc limit 1;
select	date,ach from daily_sales order By ach desc limit 5;
select	date,ach from daily_sales order By ach  limit 3;
select	date,ach from daily_sales order By date desc;

--Using As(Alias)

Select sum(ach) as Total_sales from daily_sales;
select count(day) as Total_days from daily_sales;
Select avg(ach) as average_sales from daily_sales;
select min(ach) as lowest_sales from daily_sales;
select max(ach) as highest_sales from daily_sales;

--Group by Clause

Select week,sum(ach) from daily_sales group by week;
select week,avg(ach) from daily_sales group by week;
Select week,count(*) as weekly_sales_record from daily_sales group by week;

--(Q) Analyze weekly sales performance by calculating total revenue, average daily sales, 
--highest and lowest sales values, and the total number of sales records for each week.

select week,
    sum(ach) as Total_sales,
    avg(ach) as Average_sales,
    max(ach) as Highest_sales,
    min(ach) as lowest_sales,
    count(*) as weekly_Sales_record 
    from daily_sales 
    group by week;

--Having Clause

select week,avg(ach) as Average_sales from daily_sales group by week having avg(ach) > 35000;
select date,ach as total_sales from daily_sales where ach > 20000;

select week,
sum(ach) as Total_sales from daily_sales 
group by week having 
sum(ach) > 150000;

select week,
sum(ach) as Total_sales from daily_sales 
where ach > 20000 
group by week having 
sum(ach) > 150000;

--(Q) Week 2 Sales dropped by 18%.Find which week had the highest avg(Average bill value) 
--and Show weeks with revenue Above 200000

select week,sum(ach),avg(ach) from daily_sales 
where inv > 8 
group by week 
having avg(ach) > 30000 
order by avg(ach) desc;
select week, sum(ach), avg(abv) from daily_Sales group by week having sum(ach) > 200000 order by avg(abv) desc limit 1;

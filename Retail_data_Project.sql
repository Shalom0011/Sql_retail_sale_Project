-- Create Database
Use sql_project;

-- Create Table
Create Table retail_sales (
	transactions_id	INT PRIMARY KEY,
    sale_date	DATE,
    sale_time	TIME,
    customer_id	INT,
    gender	VARCHAR(10),
    age	INT,
    category VARCHAR(25),	
    quantity	INT,
    price_per_unit	FLOAT,
    cogs	FLOAT,
    total_sale FLOAT
);
-- Data Cleaning
select * from retail_sales
where 
	transactions_id is null
    or
    sale_date is null
    or
    sale_time is null
    or
    customer_id is null
    or
    gender is null
    or
    age is null
    or 
    category is null
    or
    quantity is null
    or
    cogs is null
    or
    total_sale is null;

-- How many sales do we have
select count(*) as total_sale from retail_sales;

-- How many unique Customers do we have
select count(Distinct customer_id) as total_sale from retail_sales;

-- How many categories
select Distinct category from retail_sales;

-- Data Analysis and Business Key Questions and Answeer

-- My Analysis & Findings
-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)

-- Q.1 Write a SQL query to retrieve all columns for sales made on '2022-11-05
Select * from retail_sales
where sale_date = '2022-11-05';

-- Q.2 Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022
select * from retail_sales
where category = 'Clothing'
and TO_CHAR (sale_date, 'YYYY-MM') = '2022-11'
and quantity >= 4

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.
select
	category,
    sum(total_sale) as Total_sale
from retail_sales
group by 1

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.
Select
	round(avg(age), 2)
from retail_sales
where category = 'Beauty'

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.
select * from retail_sales
where total_sale > 1000

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.
select
	category,
    gender,
    count(*) as Total_transac
from retail_sales
group by 
	category,
    gender
order by 1

-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year
select
	extract(year from sale_date) as year,
    extract(month from sale_date) as month,
	round(avg(total_sale), 2)  as AVG_sale
from retail_sales
group by 1, 2
order by 1

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 
select
	customer_id,
    sum(total_sale) as Total_sale
from retail_sales
group by 1
order by 2 desc
limit 5

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.
select
    category,
    count(distinct customer_id)
from retail_sales
group by 1

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
with Work_shift as
(
select *,
	case
    when extract(hour from sale_time) < 12 then 'Morning'
    when extract(hour from sale_time) between 12 and 17 then 'Afternoon'
else 'Evening'
end as Routine_shift
from retail_sales
)
select
	Routine_shift,
    count(*) as Total_orders
from Work_shift
group by Routine_shift

-- End of Project

    

    
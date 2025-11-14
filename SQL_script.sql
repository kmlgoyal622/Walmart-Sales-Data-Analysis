-- Create Database
CREATE DATABASE IF NOT EXISTS Walmart_sales;
-- Create Table
CREATE TABLE IF NOT EXISTS sales(
	invoice_id VARCHAR(30) NOT NULL PRIMARY KEY,
    branch VARCHAR(5) NOT NULL,
    city VARCHAR(30) NOT NULL,
    customer_type VARCHAR(30) NOT NULL,
    gender VARCHAR(30) NOT NULL,
    product_line VARCHAR(100) NOT NULL,
    unit_price DECIMAL(10,2) NOT NULL,
    quantity INT NOT NULL,
    tax_pct FLOAT(6,4) NOT NULL,
    total DECIMAL(12, 4) NOT NULL,
    date DATETIME NOT NULL,
    time TIME NOT NULL,
    payment VARCHAR(15) NOT NULL,
    cogs DECIMAL(10,2) NOT NULL,
    gross_margin_pct FLOAT(11,9),
    gross_income DECIMAL(12, 4),
    rating FLOAT(2, 1)
);

-- Data Cleaning
SELECT *
FROM sales
LIMIT 100;

-- Feature Engineering --
-- time_of_day --

SELECT time,
	(CASE 
		WHEN `time` BETWEEN "00:00:00" AND "12:00:00" Then "MORNING"
        WHEN `time` BETWEEN "12:01:00" AND "16:00:00" Then "AFTERNOON"
        ELSE "EVENING"
	END) AS time_of_day
FROM sales;

Alter Table sales
Add Column time_of_day VARCHAR(20);

UPDATE sales
SET time_of_day = (
	CASE
		WHEN `time` BETWEEN "00:00:00" AND "12:00:00" Then "MORNING"
        WHEN `time` BETWEEN "12:01:00" AND "16:00:00" Then "AFTERNOON"
        ELSE "EVENING"
	END
);

-- add column day_name --

Alter Table sales
ADD COlUMN day_name VARCHAR(20); 

UPDATE sales
SET day_name = DAYNAME(date);

-- add coumn month_name--

SELECT date, monthname(date)
FROM sales;

ALTER table sales
ADD column month_name VARCHAR(20);

UPDATE sales
SET month_name = monthname(date);

-- How many unique cities does the data have?--
SELECT COUNT(distinct City) 
FROM sales;

-- In which city is each branch?--
SELECT Distinct city, branch
FROM sales;

-- How many unique product lines does the data have?--
SELECT distinct product_line
From sales;

-- What is the most common payment method?--
SELECT COUNT(payment), payment
FROM sales
GROUP BY payment
ORDER BY COUNT(payment) DESC
LIMIT 1;

-- What is the most selling product line? --
SELECT product_line, COUNT(product_line) AS COUNT
FROM sales
GROUP BY product_line
Order by COUNT(product_line) DESC;

-- What is the total revenue by month? --
SELECT month_name AS month, SUM(total) AS total_revenue
FROM sales
GROUP BY month
ORDER BY total_revenue DESC;

-- What month had the largest COGS? --
SELECT month_name AS month, SUM(cogs) AS largest_cogs
FROM sales
GROUP BY month
ORDER BY largest_cogs DESC;


-- What product line had the largest revenue? --
SELECT product_line, SUM(total) AS largest_revenue
FROM sales
GROUP BY product_line
ORDER BY largest_revenue DESC;

-- What is the city with the largest revenue? --
SELECT city, SUM(total) AS largest_revenue
FROM sales
GROUP BY city
ORDER BY largest_revenue DESC;

-- What product line had the largest VAT? --
SELECT product_line, AVG(tax_pct) AS avg_VAT
FROM sales
GROUP BY product_line
ORdER BY avg_VAT DESC;

-- Fetch each product line and add a column to those product line showing "Good", "Bad". Good if its greater than average sales --


-- Which branch sold more products than average product sold? --
Select branch, SUM(quantity) AS qty
From sales
GRoup by branch
Having SUM(quantity) > (SELECT Avg(quantity) FROM sales); 

-- What is the average rating of each product line? --
SELECT product_line, round(AVG(rating), 2) AS AVG_rating
FROM sales
GROUP BY product_line;

-- What is the most common product line by gender? --
SELECT gender, product_line, COUNT(gender)
FROM sales
GROUP BY gender, product_line
ORDER BY COUNT(gender) DESC;


-- ---------- Sales -------

-- Number of sales made in each time of the day per weekday --
SELECT COUNT(invoice_id) AS Num_sales, time_of_day
FROM sales
WHERE day_name = "Sunday" -- change day_name according to your requirement --
GROUP BY time_of_day
ORDER BY Num_sales DESC;

-- Which of the customer types brings the most revenue? --
SELECT customer_type, ROUND(SUM(total), 2) AS Revenue
FROM sales
GROUP BY customer_type
ORDER BY Revenue DESC;

-- Which city has the largest tax percent/ VAT (Value Added Tax)? --
SELECT city, Avg(tax_pct) AS lar_VAT
FROM sales
GROUP BY city
ORDER BY lar_VAT DESC;

-- Which customer type pays the most in VAT? --
SELECT customer_type, Avg(tax_pct) AS VAT_paid
FROM sales
group by customer_type
order by VAT_paid DESC;

-- ---------- Customer ---------

-- How many unique customer types does the data have? --
SELECT DISTINCT(customer_type)
FROM sales;

-- How many unique payment methods does the data have? --
SELECT DISTINCT(payment)
FROM sales;

-- What is the most common customer type? --
SELECT customer_type, COUNT(customer_type) AS COUNT
from sales
GROUP BY customer_type
ORDER BY COUNT DESC; 

-- Which customer type buys the most? --
SELECT customer_type, COUNT(*) AS COUNT
from sales
GROUP BY customer_type
ORDER BY COUNT DESC; 

-- What is the gender of most of the customers? --
SELECT COUNT(gender) as count, gender
FROM sales
GROUP BY gender
Order by count DESC;

-- What is the gender distribution per branch? --
SELECT gender, count(gender) AS gender_cnt
from sales
WHERE branch = "C"     -- select specific branch --
GROUP BY gender
ORDER BY gender_cnt;

-- Which time of the day do customers give most ratings? --
SELECT time_of_day, COUNT(rating) AS num_rating
FROM sales
GROUP BY time_of_day
ORDER BY num_rating DESC;

-- Which time of the day do customers give most ratings per branch? --
SELECT time_of_day, COUNT(rating) AS num_rating
FROM sales
WHERE branch = "C"
GROUP BY time_of_day
ORDER BY num_rating DESC;

-- Which day of the week has the best avg rating? --
SELECT day_name, AVG(rating) AS best_avg_rating
FROM sales
GROUP BY day_name
ORDER BY best_avg_rating DESC;

-- Which day of the week has the best average ratings per branch? --
SELECT day_name, AVG(rating) AS best_avg_rating
FROM sales
WHERE branch = "C"   -- select specific branch
GROUP BY day_name
ORDER BY best_avg_rating DESC;




























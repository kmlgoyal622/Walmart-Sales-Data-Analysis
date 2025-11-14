# Walmart Sales Data Analysis

## Overview
This project involves analyzing Walmart sales data to gain insights into sales patterns, customer behavior, and product performance. The analysis helps in understanding key metrics like total sales, customer demographics, and product preferences, which can guide business decisions and strategies. The dataset was obtained from the Kaggle Walmart Sales Forecasting Competition.

## Project Objectives
- **Sales Analysis**: Identify sales trends, peak periods, and overall performance metrics.
- **Customer Analysis**: Examine customer demographics and purchasing behavior to understand different customer segments.
- **Product Analysis**: Analyze product line performance, identify top-selling products, and evaluate the impact of pricing on sales.

## Data Description
The dataset used in this project contains transactional data from Walmart, including sales information, customer details, and product data. Below are the key columns:

- **Invoice ID**: Unique identifier for each transaction.
- **Branch**: Store branch identifier.
- **City**: Location of the store.
- **Customer Type**: Type of customer (`Member` or `Normal`).
- **Gender**: Gender of the customer.
- **Product Line**: Category of the product purchased.
- **Unit Price**: Price per unit of the product.
- **Quantity**: Number of units purchased.
- **Total**: Total amount paid, including tax.
- **Date**: Date of the transaction.
- **Time**: Time of the transaction.
- **Payment**: Payment method used by the customer.
- **COGS**: Cost of goods sold.
- **Gross Margin Percentage**: Gross margin percentage of the product.
- **Gross Income**: Gross income from the transaction.
- **Rating**: Customer rating of the transaction.

## Business Questions Answered
### Generic Questions
- **How many unique cities does the data have?**
- **In which city is each branch?**

### Product Analysis
- **How many unique product lines does the data have?**
- **What is the most common payment method?**
- **What is the most selling product line?**
- **What is the total revenue by month?**
- **What month had the largest COGS?**
- **What product line had the largest revenue?**
- **What is the city with the largest revenue?**
- **What product line had the largest VAT?**
- **Fetch each product line and add a column to those product lines showing "Good" or "Bad". "Good" if it's greater than average sales.**
- **Which branch sold more products than the average product sold?**
- **What is the most common product line by gender?**
- **What is the average rating of each product line?**

### Sales Analysis
- **Number of sales made in each time of the day per weekday.**
- **Which of the customer types brings the most revenue?**
- **Which city has the largest tax percent/VAT (Value Added Tax)?**
- **Which customer type pays the most in VAT?**

### Customer Analysis
- **How many unique customer types does the data have?**
- **How many unique payment methods does the data have?**
- **What is the most common customer type?**
- **Which customer type buys the most?**
- **What is the gender of most of the customers?**
- **What is the gender distribution per branch?**
- **Which time of the day do customers give the most ratings?**
- **Which time of the day do customers give the most ratings per branch?**
- **Which day of the week has the best average ratings?**
- **Which day of the week has the best average ratings per branch?**

## SQL Scripts
SQL scripts are used for data manipulation and analysis. Key operations include:
- Creating the database and table structure.
- Inserting data into tables.
- Running queries for sales, customer, and product analysis.

## Analysis Performed
### 1. Sales Analysis
- **Total Sales by Month and Year**: Identified trends in sales over time.
- **Top Performing Branches**: Analyzed sales performance by branch and location.
- **Sales Distribution by Payment Methods**: Examined the most preferred payment methods.

### 2. Customer Analysis
- **Customer Segmentation**: Segmented customers based on type and gender to find purchasing patterns.
- **Average Spending**: Calculated average spending per customer type and gender.

### 3. Product Analysis
- **Top-Selling Product Lines**: Identified which product lines generate the most revenue.
- **Effect of Unit Price on Sales**: Analyzed how pricing affects sales volume.
- **Customer Feedback**: Reviewed ratings to gauge product and service quality.

## Key Insights
- **Seasonal Sales Trends**: Highlighted peak sales periods and low-performing months.
- **Customer Preferences**: Members tend to spend more on average compared to normal customers.
- **Product Line Popularity**: Health and Beauty, and Electronics were identified as top-performing categories.

Conclusion
This project provides valuable insights into Walmart’s sales dynamics, helping to make data-driven decisions in retail management. The analysis not only highlights key sales trends but also uncovers customer preferences and product performance, paving the way for strategic business improvements.

Contact
For questions or collaborations, feel free to contact me at [kmlgoyal622@gmail.com].
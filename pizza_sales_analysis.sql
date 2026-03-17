-- daily analysis of total orders
SELECT
DATENAME(WEEKDAY, order_date) AS order_day,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DATENAME(WEEKDAY, order_date)

SELECT * FROM pizza_sales

-- Hourly trend for pizza orders
SELECT 
DATEPART(HOUR, order_time) AS hours,
COUNT(DISTINCT order_id) AS total_orders
FROM pizza_sales
GROUP BY DATEPART(HOUR, order_time)
ORDER BY DATEPART(HOUR, order_time)

-- Percentage of sales by pizza category
SELECT 
    pizza_category,
    SUM(total_price) AS total_sales,
    ROUND(SUM(total_price) / (SELECT SUM(total_price) FROM pizza_sales) * 100, 2) AS total_sales_percent
FROM pizza_sales
GROUP BY pizza_category;

-- Percentage of sales by pizza sizes
SELECT 
    pizza_size, 
    SUM(total_price) AS total_sales,
    ROUND(SUM(total_price) / (SELECT SUM(total_price) FROM pizza_sales) * 100, 2) AS total_sales_percent
FROM pizza_sales
GROUP BY pizza_size
ORDER BY total_sales_percent DESC;

-- Total pizza sold by each category
SELECT
pizza_category,
SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_category

-- Top 5 best sellers by total pizzas sold
SELECT TOP 5
pizza_name,
SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizzas_sold DESC

-- Bottom 5 sellers by total pizzas sold
SELECT TOP 5
pizza_name,
SUM(quantity) AS total_pizzas_sold
FROM pizza_sales
GROUP BY pizza_name
ORDER BY total_pizzas_sold ASC



--  (SQL SERVER 16.0.1000 - DESKTOP-CML9JOF\Arti Chauhan)




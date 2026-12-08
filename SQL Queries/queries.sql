-- Superstore Sales Analysis: all queries
-- Table: data   (one row per order line: 9,994 rows)
-- Dates are stored as text in M/D/YYYY format, so the year and month are cut out with SUBSTR.
-- One order can have several lines, so orders are counted with COUNT(DISTINCT Order_ID).
-- Every query ends with a semicolon, so the whole file can be run as one script.


-- Q0: Data checks (lines, orders, customers)
SELECT COUNT(*) AS total_lines,
       COUNT(DISTINCT Order_ID) AS total_orders,
       COUNT(DISTINCT Customer_ID) AS total_customers
FROM data;


-- Q1: Sales, profit, and profit margin per year
SELECT SUBSTR(Order_Date, -4) AS Year,
       ROUND(SUM(Sales), 2) AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit,
       ROUND(SUM(Profit) * 100.0 / SUM(Sales), 2) AS profit_margin_pct
FROM data
GROUP BY Year
ORDER BY Year;


-- Q2: Top 3 cities by number of unique orders
-- Note: cities with the same name in different states are merged.
SELECT City,
       COUNT(DISTINCT Order_ID) AS total_orders
FROM data
GROUP BY City
ORDER BY total_orders DESC, City ASC
LIMIT 3;


-- Q3: Customers with 5 or more orders (598 customers)
SELECT Customer_ID,
       Customer_Name,
       COUNT(DISTINCT Order_ID) AS total_orders
FROM data
GROUP BY Customer_ID, Customer_Name
HAVING COUNT(DISTINCT Order_ID) >= 5
ORDER BY total_orders DESC;


-- Q4: Customers with no orders in 2017 (100 customers)
-- "Last year" means 2017, the last year in the data.
SELECT DISTINCT Customer_ID, Customer_Name
FROM data
WHERE Customer_ID NOT IN (
    SELECT DISTINCT Customer_ID
    FROM data
    WHERE SUBSTR(Order_Date, -4) = '2017'
);


-- Q5: Average order value per month
SELECT SUBSTR(Order_Date, -4) AS Year,
       CAST(SUBSTR(Order_Date, 1, INSTR(Order_Date, '/') - 1) AS INTEGER) AS Month,
       ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS avg_order_value
FROM data
GROUP BY Year, Month
ORDER BY Year, Month;


-- Q6: Sub-categories with negative total profit
SELECT Sub_Category,
       ROUND(SUM(Profit), 2) AS total_profit
FROM data
GROUP BY Sub_Category
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;


-- Q7: Histogram, how many customers placed 1, 2, 3, ... orders
SELECT total_orders_per_customers AS order_count,
       COUNT(*) AS customers
FROM (
    SELECT Customer_ID,
           COUNT(DISTINCT Order_ID) AS total_orders_per_customers
    FROM data
    GROUP BY Customer_ID
) AS t
GROUP BY total_orders_per_customers
ORDER BY order_count;


-- Q8: Share of loss-making order lines per category
SELECT Category,
       COUNT(*) AS total_lines,
       COUNT(CASE WHEN Profit < 0 THEN 1 END) AS loss_lines,
       ROUND(COUNT(CASE WHEN Profit < 0 THEN 1 END) * 100.0 / COUNT(*), 2) AS loss_percentage
FROM data
GROUP BY Category
ORDER BY loss_percentage DESC;


-- Q9: Best product per category by total sales
SELECT Category, Product_Name, total_Sales
FROM (
    SELECT Category,
           Product_Name,
           ROUND(SUM(Sales), 2) AS total_Sales,
           RANK() OVER (PARTITION BY Category ORDER BY SUM(Sales) DESC) AS rnk
    FROM data
    GROUP BY Category, Product_Name
) AS t
WHERE rnk = 1;


-- Q10: Month-over-month sales growth
SELECT Year,
       Month,
       total_Sales,
       LAG(total_Sales) OVER (ORDER BY Year, Month) AS Prev_Total_Sales,
       ROUND((total_Sales - LAG(total_Sales) OVER (ORDER BY Year, Month)) * 100.0
             / LAG(total_Sales) OVER (ORDER BY Year, Month), 2) AS growth_pct
FROM (
    SELECT CAST(SUBSTR(Order_Date, -4) AS INTEGER) AS Year,
           CAST(SUBSTR(Order_Date, 1, INSTR(Order_Date, '/') - 1) AS INTEGER) AS Month,
           ROUND(SUM(Sales), 2) AS total_Sales
    FROM data
    GROUP BY Year, Month
) AS t
ORDER BY Year, Month;


-- Q11: Lines and profit by discount level
SELECT Discount,
       COUNT(*) AS lines,
       ROUND(SUM(Profit), 2) AS total_profit
FROM data
GROUP BY Discount
ORDER BY Discount;


-- Q12: Lines and profit with a discount of 30% or more (1,393 lines)
SELECT COUNT(*) AS heavy_lines,
       ROUND(SUM(Profit), 2) AS heavy_profit
FROM data
WHERE Discount >= 0.3;


-- Q13: Profit on lines discounted 30% or more, by sub-category
SELECT Sub_Category,
       COUNT(*) AS heavy_lines,
       ROUND(SUM(Profit), 2) AS heavy_profit
FROM data
WHERE Discount >= 0.3
GROUP BY Sub_Category
ORDER BY heavy_profit;


-- Q14: Lines, heavy-discount lines, and total profit by sub-category
SELECT Sub_Category,
       COUNT(*) AS lines,
       COUNT(CASE WHEN Discount >= 0.3 THEN 1 END) AS heavy_discount_lines,
       ROUND(SUM(Profit), 2) AS total_profit
FROM data
GROUP BY Sub_Category
ORDER BY total_profit;


-- Q15: Supplies, profit by discount level
SELECT Discount,
       COUNT(*) AS lines,
       ROUND(SUM(Profit), 2) AS total_profit
FROM data
WHERE Sub_Category = 'Supplies'
GROUP BY Discount
ORDER BY Discount;


-- Q16: The 5 highest sales months
SELECT SUBSTR(Order_Date, -4) AS Year,
       CAST(SUBSTR(Order_Date, 1, INSTR(Order_Date, '/') - 1) AS INTEGER) AS Month,
       ROUND(SUM(Sales), 2) AS total_sales
FROM data
GROUP BY Year, Month
ORDER BY total_sales DESC
LIMIT 5;


-- Q17: The 5 lowest sales months
SELECT SUBSTR(Order_Date, -4) AS Year,
       CAST(SUBSTR(Order_Date, 1, INSTR(Order_Date, '/') - 1) AS INTEGER) AS Month,
       ROUND(SUM(Sales), 2) AS total_sales
FROM data
GROUP BY Year, Month
ORDER BY total_sales ASC
LIMIT 5;


-- Q18: Repeat buyers (customers with 5 or more orders): 598 of 793
SELECT COUNT(*) AS total_customers,
       COUNT(CASE WHEN order_count >= 5 THEN 1 END) AS customers_5_plus,
       ROUND(COUNT(CASE WHEN order_count >= 5 THEN 1 END) * 100.0 / COUNT(*), 2) AS pct_5_plus
FROM (
    SELECT Customer_ID,
           COUNT(DISTINCT Order_ID) AS order_count
    FROM data
    GROUP BY Customer_ID
) AS t;

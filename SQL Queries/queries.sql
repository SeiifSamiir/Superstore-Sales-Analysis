-- Q1: Total sales and profit per year
SELECT SUBSTR(Order_Date, -4) AS Year,
       ROUND(SUM(Sales), 2)  AS total_sales,
       ROUND(SUM(Profit), 2) AS total_profit
FROM data
GROUP BY Year
ORDER BY Year ASC;

-- Q2: Top 3 cities by number of unique orders
-- NOTE: the table has 9,994 rows but only 5,009 unique orders.
-- One order can have several product rows, so count orders with COUNT(DISTINCT Order_ID).
SELECT City,
       COUNT(DISTINCT Order_ID) AS total_orders
FROM data
GROUP BY City
ORDER BY total_orders DESC, City ASC
LIMIT 3

-- Q3: Customers with more than 5 orders
SELECT Customer_ID,
       Customer_Name,
       COUNT(DISTINCT Order_ID) AS total_orders
FROM data
GROUP BY Customer_ID, Customer_Name
HAVING COUNT(DISTINCT Order_ID) > 5
ORDER BY total_orders DESC LIMIT 5


-- Q4: Customers with no orders in 2017
SELECT DISTINCT Customer_ID ,  Customer_Name 
FROM data
WHERE Customer_ID NOT IN (SELECT DISTINCT Customer_ID
FROM data
WHERE  SUBSTR(Order_Date , -4)  = '2017'
)


-- Q5: Average order value per month
SELECT SUBSTR(Order_Date, -4) AS Year,
       CAST(SUBSTR(Order_Date, 1, INSTR(Order_Date, '/') - 1) AS INTEGER) AS Month,
       ROUND(SUM(Sales) / COUNT(DISTINCT Order_ID), 2) AS avg_order_value
FROM data
GROUP BY Year, Month
ORDER BY Year, Month


-- Q6: Sub-categories with negative total profit
SELECT Sub_Category , ROUND(SUM(Profit) , 2) AS total_profit
FROM data
GROUP BY Sub_Category
HAVING total_profit < 0
ORDER BY total_Profit ASC


-- Q7: Histogram of orders per customer
SELECT total_orders_per_customers AS order_count,
       COUNT(*) AS customers
FROM (
    SELECT Customer_ID,
           COUNT(DISTINCT Order_ID) AS total_orders_per_customers
    FROM data
    GROUP BY Customer_ID
) AS t
GROUP BY order_count
ORDER BY order_count


-- Q8: Share of loss-making order lines per category
SELECT Category,
       COUNT(*) AS total_lines,
       COUNT(CASE WHEN Profit < 0 THEN 1 END) AS loss_lines,
       ROUND(COUNT(CASE WHEN Profit < 0 THEN 1 END) * 100.0 / COUNT(*), 2) AS loss_percentage
FROM data
GROUP BY Category
ORDER BY loss_percentage DESC


-- Q9: Best product per category by total sales
SELECT Category , Product_Name , total_Sales
FROM(
SELECT Category , Product_Name , ROUND(SUM(Sales) , 2) AS total_Sales ,
Rank () over (PARTITION BY Category  ORDER BY SUM(Sales) DESC) AS rnk
From data
GROUP BY Category , Product_Name) AS t
where rnk = 1


-- Q10: Month-over-month sales growth
SELECT Year , Month , total_Sales  , LAG(total_Sales) OVER (ORDER BY Year , Month) As Prev_Total_Sales , 
ROUND( (total_Sales - LAG(total_Sales) OVER (ORDER BY Year , Month)) * 100  /  LAG(total_Sales) OVER (ORDER BY Year , Month) , 2 ) AS growth_pct
From(
SELECT CAST(SUBSTR(Order_Date , -4) AS INTEGER) As Year , CAST(SUBSTR(Order_Date  , 1 , INSTR(Order_Date  , '/' ) - 1) AS INTEGER) As Month , ROUND(SUM(Sales) , 2) AS total_Sales
From Data
GROUP  BY Year , Month 
) As t
ORDER BY Year , Month


-- Q11: Profit by discount level
SELECT Discount,
       COUNT(*) AS lines,
       ROUND(SUM(Profit), 2) AS total_profit
FROM data
GROUP BY Discount
ORDER BY Discount;
# Superstore Sales Analysis

## 📌 Project Overview
This project explores the **Sample Superstore** dataset to understand sales performance, profitability, customer segments, product categories, and regional trends. The goal is to turn raw sales data into clear, useful business insights that can support better decisions.

## 🎯 Project Objectives
- Analyze overall sales and profit performance.
- Compare performance across customer segments and regions.
- Identify the most and least profitable product categories and sub-categories.
- Explore order trends over time.
- Examine the relationship between discounts, sales, and profit.
- Highlight opportunities to improve business performance.

## 📂 Repository Structure
```text
Superstore-Sales-Analysis/
├── Dataset/
│   └── Sample - Superstore.csv
├── SQL Queries/
│   └── queries.sql.txt
├── Excel/
├── Images/
└── README.md
```

## 📊 Dataset
The project uses the **Sample - Superstore.csv** dataset. It contains order-level information about sales transactions, including order and shipping dates, customers, product details, geographic information, sales, quantity, discounts, and profit.

### Main fields
| Field | Description |
|---|---|
| Row ID | Unique row identifier |
| Order ID | Order reference |
| Order Date | Date the order was placed |
| Ship Date | Date the order was shipped |
| Ship Mode | Shipping method |
| Customer ID / Customer Name | Customer identifiers and names |
| Segment | Customer segment |
| Country, City, State, Postal Code, Region | Geographic details |
| Product ID / Product Name | Product identifiers and names |
| Category / Sub-Category | Product classification |
| Sales | Sales amount |
| Quantity | Units ordered |
| Discount | Discount applied |
| Profit | Profit or loss from the order line |

## 🔍 Analysis Questions
1. What are the overall sales and profit results?
2. Which regions and states generate the highest sales and profit?
3. Which customer segments contribute most to performance?
4. Which product categories and sub-categories are most and least profitable?
5. How do sales and profit change over time?
6. Do higher discounts correspond with lower or negative profit?
7. Which products contribute most to sales and profitability?
8. How does customer ordering activity vary, and which customers may be at risk of becoming inactive?

## 🛠️ Tools & Technologies
- **SQL** – Used to query, aggregate, and analyze the dataset and calculate the business findings documented below.
- Additional tools for visualization and dashboard development will be added as those project stages are completed.

## 🚀 Project Workflow
1. **Data Collection** – Load the Sample Superstore dataset.
2. **Data Understanding** – Review columns, data types, and data quality.
3. **SQL Analysis** – Query the data using the scripts saved in the `SQL Queries` folder to investigate discounts, profitability, yearly performance, seasonality, sub-categories, and customer activity.
4. **Insights & Recommendations** – Interpret the results and identify practical business opportunities.
5. **Visualization** – Planned next step: communicate the findings through charts and an interactive dashboard.

## 📈 Key Business Insights

### 1. Impact of Discounts on Profitability
- Order lines with discounts of **30% or higher** generate losses overall, with combined losses of approximately **$135,000**.
- The impact varies by product sub-category. **Tables and Bookcases** are particularly affected, while **Binders** remain profitable.
- **Recommendation:** Review discount policies and introduce category-specific discount limits to protect profit margins.

### 2. Yearly Business Growth
- Between **2014 and 2017**, sales increased by **51%**, while profit grew by **89%**.
- Profit margin improved from **10.2% in 2014 to 12.7% in 2017**, after reaching a peak of **13.4% in 2016**.
- **Recommendation:** Investigate the factors behind the strong profit growth and the slight margin decline after 2016.

### 3. Monthly Sales Seasonality
- Sales typically peak in **September, November, and December**, while **January and February** experience weaker performance.
- **November 2017** recorded the highest monthly sales at approximately **$118,000**, while **February 2014** recorded the lowest at approximately **$4,500**.
- **Recommendation:** Align inventory planning, staffing, and promotional campaigns with seasonal demand.

### 4. Unprofitable Product Sub-Categories
- Only **3 out of 17 sub-categories** generate losses, with combined losses of approximately **$22,400**.
- **Tables** record the largest loss at approximately **$17,700**. Around **55% of Table order lines** receive discounts of 30% or higher.
- **Supplies** also generates losses despite having no heavy discounts, suggesting that pricing, costs, or product mix may be contributing factors.
- **Recommendation:** Reassess pricing, discount strategies, and costs for underperforming sub-categories.

### 5. Customer Ordering Behavior
- Approximately **75% of customers (598 out of 793)** placed five or more orders.
- **100 customers (approximately 12.6%)** did not place an order during **2017**.
- **Recommendation:** Develop targeted customer re-engagement campaigns and personalized win-back offers.

## 💡 Overall Conclusion
The analysis shows that the business achieved strong sales and profit growth between 2014 and 2017. However, excessive discounts, underperforming product sub-categories, seasonal fluctuations, and inactive customers present opportunities for improvement. Better discount management, targeted promotions, and customer retention strategies could help improve profitability and support sustainable growth.

## 📁 How to Use
1. Clone or download this repository.
2. Open the CSV file in your preferred SQL or data analysis environment.
3. Open the scripts in the `SQL Queries` folder to review or reproduce the analysis.
4. Use the dataset to extend the findings or perform additional analysis.

## 👤 Author
**Seif Samiir**

---

*This repository is a data analysis project built for learning and demonstrating data analysis skills.*

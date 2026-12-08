# 🛒 Superstore Sales Analysis

An end-to-end analysis of the **Sample Superstore** dataset using **SQL** for the analysis and **Excel** for the charts. The project looks at sales and profit trends, discounts, product profitability, seasonality and customer behaviour, and turns the results into business recommendations.

---

## 📌 At a Glance

| Metric | Value |
|---|---|
| Order lines | 9,994 |
| Unique orders | 5,009 |
| Unique customers | 793 |
| Period covered | Jan 2014 – Dec 2017 |
| Total sales | ≈ $2.30M |
| Total profit | ≈ $286.4K |

---

## 📊 Dashboard

Five charts built in Excel from the SQL results. Each one is explained in [Key Findings](#-key-findings).

<table>
  <tr>
    <td align="center" width="50%">
      <b>Sales & Profit by Year</b><br>
      <img src="Images/Total%20Profit%20Per%20Year.png" alt="Sales and Profit by Year"><br>
      <sub>Sales +51% and profit +89% from 2014 to 2017</sub>
    </td>
    <td align="center" width="50%">
      <b>Monthly Sales 2014–2017</b><br>
      <img src="Images/Monthly%20Sales%202014%20to%202017.png" alt="Monthly Sales 2014 to 2017"><br>
      <sub>Peaks in Sep, Nov and Dec; lows in Jan and Feb</sub>
    </td>
  </tr>
  <tr>
    <td align="center" width="50%">
      <b>Total Profit by Discount Level</b><br>
      <img src="Images/Discount_profit.png" alt="Total Profit by Discount Level"><br>
      <sub>Discounts of 30% or more lose ≈ $135K</sub>
    </td>
    <td align="center" width="50%">
      <b>Profit by Sub-Category</b><br>
      <img src="Images/Profit%20By%20Sub%20Category.png" alt="Profit by Sub-Category"><br>
      <sub>Tables, Bookcases and Supplies lose money</sub>
    </td>
  </tr>
  <tr>
    <td align="center" colspan="2">
      <b>Customers by Number of Orders</b><br>
      <img src="Images/Customers%20by%20number%20of%20orders.png" alt="Customers by Number of Orders" width="50%"><br>
      <sub>75% of customers placed 5 or more orders</sub>
    </td>
  </tr>
</table>

---

## 📂 Repository Structure

```text
Superstore-Sales-Analysis/
├── Dataset/
│   └── Sample - Superstore.csv                 # Raw data (one row per order line)
├── SQL Queries/
│   └── queries.sql                             # All analysis queries (Q0–Q18)
├── Excel/                                      # Query results + charts
│   ├── Sales_and_profit_by_year.xlsx
│   ├── Monthly_Sales_From2014_to2017.xlsx
│   ├── total_profit_by_discount_Level.xlsx
│   ├── Profit_By_SubCategory.xlsx
│   └── Customers_by_theNumber_OfOrders.xlsx
├── Images/                                     # Dashboard charts (shown above)
│   ├── Total Profit Per Year.png
│   ├── Monthly Sales 2014 to 2017.png
│   ├── Discount_profit.png
│   ├── Profit By Sub Category.png
│   └── Customers by number of orders.png
└── README.md
```

---

## 📊 Dataset

**Sample - Superstore.csv** has one row per order line, with 21 columns:

| Group | Fields |
|---|---|
| Order | Row ID, Order ID, Order Date, Ship Date, Ship Mode |
| Customer | Customer ID, Customer Name, Segment |
| Location | Country, City, State, Postal Code, Region |
| Product | Product ID, Category, Sub-Category, Product Name |
| Measures | Sales, Quantity, Discount, Profit |

> **Note:** One order can have several lines, so the queries count orders with `COUNT(DISTINCT Order_ID)`. Dates are stored as text in `M/D/YYYY` format, so the year and month are taken out with `SUBSTR` / `INSTR`.

---

## 🛠️ Tools

- **SQL (SQLite syntax):** data checks, aggregation, window functions (`RANK`, `LAG`), subqueries and conditional counts
- **Microsoft Excel:** storing query results and building charts

---

## 🔍 Business Questions & Queries

Every query is in [`SQL Queries/queries.sql`](SQL%20Queries/queries.sql).

| # | Question |
|---|---|
| Q0 | How many lines, orders and customers does the data contain? |
| Q1 | What are sales, profit and profit margin for each year? |
| Q2 | Which 3 cities have the most orders? |
| Q3 / Q18 | Which customers placed 5 or more orders, and what share of customers is that? |
| Q4 | Which customers placed no orders in 2017? |
| Q5 | What is the average order value each month? |
| Q6 / Q14 | Which sub-categories lose money? |
| Q7 | How many customers placed 1, 2, 3, … orders? |
| Q8 | What share of order lines lose money in each category? |
| Q9 | What is the best-selling product in each category? |
| Q10 | What is the month-over-month sales growth? |
| Q11 – Q13 | How do discounts affect profit, overall and by sub-category? |
| Q15 | Why does Supplies lose money? |
| Q16 / Q17 | Which months had the highest and lowest sales? |

---

## 📈 Key Findings

### 1. Sales and profit grew strongly between 2014 and 2017

![Sales and Profit by Year](Images/Total%20Profit%20Per%20Year.png)

| Year | Sales | Profit | Margin |
|---|---|---|---|
| 2014 | $484,248 | $49,544 | 10.23% |
| 2015 | $470,533 | $61,619 | 13.10% |
| 2016 | $609,206 | $81,795 | 13.43% |
| 2017 | $733,215 | $93,439 | 12.74% |

- Sales grew **51%** and profit grew **89%** from 2014 to 2017.
- Sales dipped slightly in 2015, but profit still rose, so the margin improved.
- The margin peaked at **13.4% in 2016** and fell slightly to **12.7% in 2017**.

### 2. Discounts of 30% or more always lose money

![Total Profit by Discount Level](Images/Discount_profit.png)

- Discounts of 0–20% are profitable. Every discount level of **30% and above** makes a loss.
- The **1,393 order lines** with a discount of 30% or more lose about **$135,400** in total.
- The heavy-discount losses are largest in **Binders (−$38.5K)**, **Tables (−$30.7K)** and **Machines (−$29.6K)**. Binders still end up profitable overall because their full-price sales are high.

### 3. Three sub-categories lose money

![Profit by Sub-Category](Images/Profit%20By%20Sub%20Category.png)

- Only **3 of 17** sub-categories lose money, about **$22,400** in total: **Tables (−$17.7K)**, **Bookcases (−$3.5K)** and **Supplies (−$1.2K)**.
- **55% of Table lines** (176 of 319) have a discount of 30% or more, which explains most of the loss.
- **Supplies** has no heavy discounts. It makes a profit at full price (+$1.7K) but loses money on its 20%-discount lines (−$2.9K).
- **Furniture** has the highest share of loss-making lines (**33.7%**), more than twice that of Office Supplies (14.7%) and Technology (14.7%).
- The most profitable sub-categories are **Copiers ($55.6K)**, **Phones ($44.5K)** and **Accessories ($41.9K)**.

### 4. Sales follow a clear seasonal pattern

![Monthly Sales 2014–2017](Images/Monthly%20Sales%202014%20to%202017.png)

- Sales peak in **September, November and December**. **January and February** are the weakest months every year.
- Best month: **November 2017 (≈ $118.4K)**. Worst month: **February 2014 (≈ $4.5K)**.
- After a dip in 2015 (peak ≈ $76.0K, below 2014's ≈ $81.8K), the yearly peak rose to ≈ $97.0K in 2016 and ≈ $118.4K in 2017, in line with the yearly growth.

### 5. Most customers come back

![Customers by Number of Orders](Images/Customers%20by%20number%20of%20orders.png)

- **598 of 793 customers (75.4%)** placed 5 or more orders. The most common count is 5 orders (134 customers).
- Only **12 customers** ordered once.
- **100 customers (12.6%)** placed no orders in 2017 and may be at risk of churning.

### 6. Other results

- **Top cities by orders:** New York City (450), Los Angeles (384), Philadelphia (265).
- **Best-selling product per category:**
  - Technology: Canon imageCLASS 2200 Advanced Copier ($61.6K)
  - Office Supplies: Fellowes PB500 Electric Punch Plastic Comb Binding Machine with Manual Bind ($27.5K)
  - Furniture: HON 5400 Series Task Chairs for Big and Tall ($21.9K)

---

## 💡 Recommendations

1. **Cap discounts below 30%.** Set limits by sub-category, starting with Tables, Binders, Machines and Bookcases.
2. **Review Tables and Bookcases.** Look at pricing, costs and discounting, or reduce promotions for them.
3. **Fix Supplies discounting.** It is profitable at full price, so the 20% discount should be reduced or removed.
4. **Plan for the seasons.** Build stock and staff up for September to December, and use promotions to lift sales in January and February.
5. **Win back inactive customers.** Target the 100 customers with no 2017 orders with personalised offers.

---

## ✅ Conclusion

Superstore grew sales by 51% and profit by 89% over four years, and most of its customers are repeat buyers. The biggest drain on profit is heavy discounting: discounts of 30% or more lose about $135K and account for most of the losses in Tables and Bookcases. Better discount rules, planning around the seasonal peaks and a campaign to win back inactive customers are the clearest ways to raise profit.

---

## ▶️ How to Reproduce

1. Clone the repository:
   ```bash
   git clone https://github.com/SeiifSamiir/Superstore-Sales-Analysis.git
   ```
2. Import `Dataset/Sample - Superstore.csv` into SQLite (for example with DB Browser for SQLite) as a table named **`data`**, with spaces and hyphens in column names replaced by underscores (for example `Order_ID`, `Sub_Category`). The file is **not UTF-8**, so choose the *Windows-1252 / Latin-1* encoding when importing, or some product names will fail or show broken characters.
3. Run `SQL Queries/queries.sql`. Every query ends with a semicolon, so the whole file runs as one script.
4. Open the workbooks in `Excel/` to see the query results and charts.

---

## 👤 Author

**Seif Samiir**

*A data analysis portfolio project built to practise SQL and data storytelling.*

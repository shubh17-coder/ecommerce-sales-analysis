# E-Commerce Sales Analysis

## 📌 Project Overview

An internship project that analyzes e-commerce sales data to understand performance across states, product categories, products, payment methods and time.

The project combines **SQL analysis (MySQL)** with an interactive **Power BI dashboard**, with Excel used for data cleaning and preparation.

> **Dataset:** Provided as part of the internship.

## 🎯 Business Questions

1. Which state generates the highest sales?
2. Which product category is the most profitable?
3. Which products generate the highest revenue?
4. Which payment method is used the most?
5. What is the monthly sales trend?

## 🛠️ Tools & Technologies

* **Excel**: Data cleaning and checking
* **SQL (MySQL)**: Business queries and analysis
* **Power Query**: Data transformation in Power BI
* **DAX**: Measures and KPIs
* **Power BI**: Interactive dashboard

## 🧹 Data Preparation

* Imported the dataset into Excel and SQL
* Checked for duplicate records and removed them
* Identified and handled missing values
* Converted date columns to the correct date format
* Made sure numeric columns such as Sales, Quantity and Profit were formatted correctly

## 📊 Dashboard

![E-Commerce Sales Dashboard](Dashboard.png)

**KPIs shown on the dashboard:**

| Metric | Value |
|---|---|
| Total Sales | $49.38M |
| Total Profit | $7.38M |
| Total Orders | ~15K |
| Average Discount | 15.01% |

**Visuals:** Sales by State, Monthly Sales Trend, Top 10 Products by Sales, Sales and Profit by Category, Payment Mode Distribution.

**Filters:** Year, Category, State and Payment Mode.

## 💡 Key Insights

* **Overall performance:** The business made **$49.38M in sales and $7.38M in profit**, a profit margin of about **15%**.
* **State:** **Rajasthan** has the highest sales (~$7.2M), followed closely by **Karnataka** (~$7.1M). The top six states are very close to each other, between $7.0M and $7.2M.
* **Category:** **Electronics** leads in both sales (~$10.2M) and profit (~$1.55M), followed by **Clothing** (~$1.47M profit).
* **Products:** **Tablet** generates the highest product revenue (~$2.21M), followed by Smartphone (~$2.15M) and Skin Cream (~$2.09M).
* **Payment method:** **Cash on Delivery** is the most-used payment method (about 3,059 orders), but the other methods are very close, so customers use a mix of payment options.
* **Monthly trend:** Monthly sales stay between about **$3.7M and $4.4M**. They peak in **March and July**, and drop in **February** and **June**.
* **Year-on-year:** In the second year, orders increased by about 1,000, but sales fell by about $60K and profit by about $40K. This suggests a lower average order value or lower profit per order, which could be explored further.

*Chart values are read from the dashboard, so they are approximate. Possible explanations are ideas for further analysis, not confirmed causes.*

More detail is in the `Documentation` folder.

## 🔎 SQL Analysis

The SQL file in the `SQL` folder answers the business questions above using MySQL queries, covering:

* Total sales, profit, orders, average discount and quantity sold
* Sales by state
* Sales and profit by product category
* Top 10 products by sales
* Most popular payment mode
* Monthly sales trend

## 📁 Repository Structure

```text
E-Commerce-Sales-Analysis/
│
├── README.md
├── Dashboard.png
├── Excel/            # Excel files
├── SQL/              # CSV files and the SQL analysis file
├── PowerBI/          # Power BI dashboard (.pbix)
└── Documentation/    # Business insights
```

## ▶️ How to Open

1. **Dashboard:** Open the `.pbix` file in the `PowerBI` folder using Power BI Desktop.
2. **SQL analysis:** Open the `.sql` file in the `SQL` folder with MySQL Workbench. The CSV files in the same folder hold the data.
3. **Insights:** Read the file in the `Documentation` folder.

## 📈 What I Learned

* Cleaning data by removing duplicates and handling missing values
* Writing MySQL queries to answer business questions
* Building DAX measures and filters in Power BI
* Comparing year-on-year results to spot patterns that totals can hide

## 👤 Author

**Shubham Kumar Sharma**
BCA Final-Year Student | Aspiring Data Analyst
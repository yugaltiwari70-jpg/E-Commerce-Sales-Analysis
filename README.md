# 🛒 E-Commerce Sales Analysis | End-to-End Data Analytics Project

## 📌 Project Overview

This project focuses on analyzing e-commerce business performance using data analytics tools to uncover meaningful business insights.

The analysis covers sales performance, product revenue, customer behavior, geographical sales distribution, payment methods, and order management.

The goal is to transform raw business data into meaningful insights that can help businesses understand their performance and make better data-driven decisions.

## 🎯 Business Objectives

- Analyze overall revenue and sales performance.
- Identify top-performing products and product categories.
- Understand customer purchasing behavior and segmentation.
- Evaluate city-wise sales performance.
- Analyze monthly revenue trends.
- Identify the most effective sales channel.
- Understand payment method preferences.
- Evaluate delivered, cancelled, and returned orders.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data Cleaning and Preparation |
| Python | Data Analysis and Processing |
| SQL | Data Querying and Analysis |
| Power BI | Interactive Dashboards and Visualization |
| DAX | Measures and Calculated Columns |
| GitHub | Project Hosting and Version Control |

## 🔄 Data Analysis Workflow

The project follows an end-to-end data analytics workflow:

1. **Data Preparation:** Organized and prepared the e-commerce data using Microsoft Excel.
2. **Data Processing:** Used Python for data processing and analysis.
3. **SQL Analysis:** Used SQL queries to retrieve, filter, and analyze business data.
4. **Data Visualization:** Created interactive dashboards and visual reports using Power BI.
5. **Business Insights:** Interpreted the results to identify sales trends, customer behavior, and business opportunities.

## 🗂️ Power BI Data Model

The Power BI data model consists of six tables connected through five one-to-many (1:*) relationships.

### Tables Used

| Table Name | Description |
|---|---|
| Customers | Contains customer-related information |
| Orders | Contains order dates, status, sales channel, payment method, and shipping details |
| Order_Items | Contains product quantity, unit price, and discount information |
| Products | Contains product names and category information |
| DateTable | Contains date-related information for time-based analysis |
| Returns | Contains order item return information |

### Table Relationships

| No. | One Side (1) | Many Side (*) | Relationship Column | Cardinality |
|---|---|---|---|---|
| 1 | Products | Order_Items | product_id | One-to-Many (1:*) |
| 2 | Orders | Order_Items | order_id | One-to-Many (1:*) |
| 3 | Customers | Orders | customer_id | One-to-Many (1:*) |
| 4 | DateTable | Orders | Date → order_date | One-to-Many (1:*) |
| 5 | Order_Items | Returns | order_item_id | One-to-Many (1:*) |

These relationships connect customers, orders, products, and returns data. They allow Power BI to analyze sales performance, customer behavior, product trends, and order returns through a connected data model.


## 📊 Dashboard Overview

### 1. Executive Sales Dashboard

- Total Revenue
- Total Orders
- Total Customers
- Total Quantity Sold
- Monthly Revenue Trend
- Sales Channel Performance

### 2. Product Analysis Dashboard

- Top 10 Products by Revenue
- Product Category Performance
- Best-Selling Products by Quantity
- Product Quantity Analysis
- Product Details

### 3. Customer Analysis Dashboard

- Customer Segmentation
- City-wise Revenue Analysis
- Customer Purchase Analysis
- Customer Performance

### 4. Sales & Payment Dashboard

- Monthly Sales Trend
- Payment Method Analysis
- Order Status Analysis
- Sales Performance Analysis

## 🖼️ Dashboard Screenshots

### 1. Executive Sales Dashboard

![Executive Sales Dashboard](05_Dashboard_Screenshots/DASHBOARD_screenshot1.png)

### 2. Product Analysis Dashboard

![Product Analysis Dashboard](05_Dashboard_Screenshots/DASHBOARD_screenshot2.png)

### 3. Customer Analysis Dashboard

![Customer Analysis Dashboard](05_Dashboard_Screenshots/DASHBOARD_screenshot3.png)

### 4. Sales & Payment Dashboard

![Sales & Payment Dashboard](05_Dashboard_Screenshots/DASHBOARD_screenshot4.png)

## 💡 Key Business Insights

### 1. Product Performance

- Smart Watch generated the highest revenue ₹7,62,240 among individual products.
- Facewash was the best-selling product by quantity, with **308 units sold**.
- Fashion was the highest revenue-generating product category.

### 2. Sales Channel Performance

- Mobile App was the highest-performing sales channel in terms of revenue.

### 3. Monthly Sales Performance

- October recorded the highest monthly revenue of **₹255,442.85**.

### 4. Geographical Sales Performance

- Ahmedabad was the highest revenue-generating city, contributing **₹715,915.55**.

### 5. Customer Segmentation

- New Customer Segment generated revenue of **₹3,205,930.75**.

### 6. Payment Method Analysis

- UPI accounted for approximately **₹1.55 million** in payment value.

### 7. Order Status Analysis

| Order Status | Number of Orders |
|---|---:|
| Delivered | 2.18K |
| Cancelled | 0.12K |
| Returned | 0.20K |

## 📈 Overall Business Performance

| Metric | Value |
|---|---:|
| Total Revenue | ₹7.12 Million |
| Total Orders | 2.5K |
| Total Customers | 800 |
| Total Quantity Sold | 7K |
| Highest Revenue Generating Product | Smart Watch ₹7,62,240 |
| Best-Selling Product by Quantity | Facewash (308 units) |

## 💼 Business Recommendations

Based on the analysis, the following actions can help improve business performance:

1. **Product Strategy:** Smart Watch generated the highest revenue, while Facewash recorded the highest quantity sold. The business can monitor demand for both products and plan suitable promotional strategies.

2. **Sales Channel Strategy:** Mobile App generated the highest revenue among sales channels. The business can focus on improving the mobile shopping experience and running targeted campaigns.

3. **Regional Strategy:** Ahmedabad recorded the highest revenue of ₹715,915.55. The business can study customer demand in this city and explore similar opportunities in other regions.

4. **Customer Retention:** The New Customer Segment contributed ₹3,205,930.75 in revenue. The business should focus on converting new customers into repeat customers through loyalty programs and personalized offers.

5. **Payment Strategy:** UPI accounted for approximately ₹1.55 million in payment value. The business should continue supporting convenient digital payment options.

6. **Order Management:** The business should analyze cancelled and returned orders to identify possible reasons and reduce order losses.

## 🧮 DAX Measures and Calculated Column

The following DAX calculations were created in Power BI to measure sales performance, customer activity, product performance, and order trends.

### 1. Total Revenue

```dax
Total Revenue =
SUMX(
    order_items,
    order_items[quantity] *
    order_items[unit_price] *
    (1 - order_items[discount_pct])
)
```

Calculates total revenue after applying product discounts.

### 2. Total Orders

```dax
Total Orders =
DISTINCTCOUNT(Orders[order_id])
```

Counts the number of unique orders.

### 3. Total Customers

```dax
Total Customers =
DISTINCTCOUNT(Customers[customer_id])
```

Counts the number of unique customers.

### 4. Units Sold

```dax
Units Sold =
SUM(order_items[quantity])
```

Calculates the total number of units sold.

### 5. Total Quantity

```dax
Total Quantity =
SUM(Order_Items[quantity])
```

Calculates the total quantity of products ordered. This measure uses the same calculation as Units Sold.

### 6. Products Sold

```dax
Products Sold =
DISTINCTCOUNT(Order_Items[product_id])
```

Counts the unique products appearing in order items.

### 7. Average Order Value (AOV)

```dax
Average Order Value =
DIVIDE(
    [Total Revenue],
    [Total Orders],
    0
)
```

Calculates the average revenue generated per order.

### 8. Best Selling Product

```dax
Best Selling Product =
VAR ProductSales =
    TOPN(
        1,
        ADDCOLUMNS(
            VALUES(Products[product_name]),
            "SoldQty", [Units Sold]
        ),
        [SoldQty], DESC
    )
RETURN
    CONCATENATEX(
        ProductSales,
        Products[product_name],
        ", "
    )
```

Identifies the product with the highest number of units sold.

### Calculated Column: YearMonthSort

```dax
YearMonthSort =
YEAR(DateTable[Date]) * 100 +
MONTH(DateTable[Date])
```

Creates a numeric Year-Month sorting value to maintain the correct chronological order in monthly visuals.

## 📁 Project Structure

```text
E-Commerce-Sales-Analysis/
│
├── EXCEL/
│   └── Book1.xlsx
│
├── POWERBI/
│   └── project1.pbix
│
├── PYTHON/
│   └── main.py
│
├── SQL/
│   └── Ecommerce_Analysis.sql
│
├── 05_Dashboard_Screenshots/
│   ├── DASHBOARD_screenshot1.png
│   ├── DASHBOARD_screenshot2.png
│   ├── DASHBOARD_screenshot3.png
│   └── DASHBOARD_screenshot4.png
│
└── README.md
```

## 🔍 Skills Demonstrated

- Data Cleaning and Data Preparation
- Exploratory Data Analysis (EDA)
- SQL Querying and Aggregation
- Python-based Data Analysis
- Data Visualization
- DAX Measures and KPI Development
- Business Intelligence
- Customer and Product Performance Analysis
- Business Insight Generation
- Data-Driven Decision Making

## 📌 Conclusion

This project demonstrates an end-to-end approach to e-commerce data analysis, from data preparation to interactive dashboard development.

By analyzing different aspects of business performance, the project identifies revenue drivers, top-performing products, customer segments, geographical opportunities, and payment trends.

The insights can help businesses make informed decisions regarding sales strategies, product performance, and customer engagement.

## 👨‍💻 Author

**Yugal Tiwari**

B.Tech – Information Technology (Data Science)

Interested in Data Analytics, Business Intelligence, and Data-Driven Decision Making.


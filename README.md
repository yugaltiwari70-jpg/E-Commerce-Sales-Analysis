# 🛒 E-Commerce Sales Analysis | End-to-End Data Analytics Project

**Author:** Yugal Tiwari · [LinkedIn](https://www.linkedin.com/in/yugal-tiwari-499b38379) · [GitHub Repository](https://github.com/yugaltiwari70-jpg/E-Commerce-Sales-Analysis)

## 📌 Project Overview

This project analyzes e-commerce business performance using Excel, Python, SQL, and Power BI. It covers sales trends, products, customers, cities, sales channels, payment methods, and order status.

The goal is to turn transaction data into clear insights that support business decisions.

## 🎯 Business Objectives

- Analyze revenue and monthly and yearly sales trends.
- Identify top-performing products and categories.
- Understand customer segments and city-wise sales.
- Compare sales channels and payment methods.
- Track delivered, cancelled, and returned orders.

## 🗃️ Dataset at a Glance

| Item | Value |
|---|---|
| Period | January 2024 to 15 December 2026 |
| Orders | 2,500 |
| Customers | 800 registered, 769 with at least one order |
| Order Line Items | 4,476 |
| Products | 25 |
| Units Ordered | 6,727 |
| Data Source | Synthetic data generated using ChatGPT |

> **Note:** This is not real business data. It was created for learning and portfolio purposes, so the insights and recommendations show the analysis approach rather than real market behavior.

> **Revenue definition:** Unless stated otherwise, revenue in this README is **gross revenue after discounts**. It includes cancelled and returned orders.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data cleaning and preparation |
| Python (pandas, NumPy) | Data quality checks, revenue, profit, and discount analysis |
| SQL (Oracle) | Data querying and business analysis |
| Power BI | Interactive dashboards and visualization |
| DAX | Measures and calculated columns |
| GitHub | Project hosting and version control |

## 🔄 Data Analysis Workflow

1. **Data Preparation:** Organized and prepared the e-commerce data in Microsoft Excel.
2. **Data Quality Checks (Python):** Checked data types, missing values, duplicate rows, and invalid quantity, price, and discount values.
3. **Exploratory Analysis (Python):** Analyzed revenue and profit by product, category, discount level, and month.
4. **SQL Analysis:** Used joins, aggregations, `HAVING`, subqueries, CTEs, `CASE`, and window functions.
5. **Visualization:** Built a four-page Power BI dashboard.
6. **Business Insights:** Interpreted the results and prepared recommendations.

## 🗂️ Power BI Data Model

The model has six main tables connected through five relationships: four one-to-many (1:*) and one one-to-one (1:1).

### Tables Used

| Table Name | Description |
|---|---|
| Customers | Customer details, city, state, signup date, and segment |
| Orders | Order date, status, sales channel, payment method, and shipping type |
| Order_Items | Quantity, unit price, and discount |
| Products | Product name, category, unit price, and unit cost |
| DateTable | Calendar fields for time-based analysis |
| Returns | Returned order items, return date, and reason |

### Table Relationships

| No. | From | To | Relationship Column | Cardinality |
|---|---|---|---|---|
| 1 | Products | Order_Items | product_id | 1:* |
| 2 | Orders | Order_Items | order_id | 1:* |
| 3 | Customers | Orders | customer_id | 1:* |
| 4 | DateTable | Orders | Date → order_date | 1:* |
| 5 | Order_Items | Returns | order_item_id | 1:1 |

## 📊 Dashboard Overview

| Page | Contents |
|---|---|
| Executive Sales | Revenue, delivered revenue, orders, customers, quantity, average order value, order status, orders by channel, monthly revenue trend |
| Product Analysis | Top products by revenue, category revenue share, product quantity, product details |
| Customer Analysis | Customer segments, top 10 customers, customer details, revenue by city, revenue by customer segment |
| Sales & Payment | Revenue by channel, payment methods, shipping type, monthly sales trend, order status, return rate, cancellation rate |

## 🖼️ Dashboard Screenshots

### 1. Executive Sales Dashboard

![Executive Sales Dashboard](05_Dashboard_Screenshots/DASHBOARD_Screenshot%201.png)

### 2. Product Analysis Dashboard

![Product Analysis Dashboard](05_Dashboard_Screenshots/DASHBOARD_Screenshot%202.png)

### 3. Customer Analysis Dashboard

![Customer Analysis Dashboard](05_Dashboard_Screenshots/DASHBOARD_Screenshot%203.png)

### 4. Sales & Payment Dashboard

![Sales & Payment Dashboard](05_Dashboard_Screenshots/DASHBOARD_Screenshot%204.png)

## 💡 Key Business Insights

### 1. Product Performance

- **Smart Watch** generated the highest product revenue: **₹7,62,240**.
- **Face Wash** had the highest quantity: **308 units**.
- **Fashion** was the top category, contributing **28.5%** of revenue, followed by Electronics at **26.42%**.

### 2. Year-wise Revenue Trend

| Year | Revenue | Note |
|---|---:|---|
| 2024 | ₹25,07,840.05 | Full year |
| 2025 | ₹24,48,026.80 | 2.39% lower than 2024 |
| 2026 | ₹21,59,162.60 | Data up to 15 December |

- 2026 is a partial year, so its total should not be compared directly with earlier years.
- For January to November, 2026 revenue was still **9.15% lower** than the same months of 2025 (₹20,85,632.25 compared with ₹22,95,701.20).

### 3. Monthly Performance

- **October 2026** had the highest single-month revenue: **₹2,55,442.85**.
- The low December 2026 figure reflects incomplete data for that month.

### 4. Sales Channel Performance

- **Mobile App** led with about **₹3.2 million** in revenue and **45.4%** of orders.

### 5. Geographical Performance

- **Ahmedabad** was the top city with **₹7,15,915.55**, only slightly ahead of Kolkata.

### 6. Customer Segmentation

| Segment | Customers | Gross Revenue |
|---|---:|---:|
| New | 373 | ₹32,05,930.75 |
| Regular | 326 | ₹30,50,366.90 |
| Premium | 101 | ₹8,58,731.80 |

The **New** segment generated the most revenue, closely followed by **Regular**.

A clustered bar chart (axis: customer segment, value: Total Revenue) compares the three segments.

### 7. Payment Methods

- **UPI** had the largest share: about **₹1.55 million (21.73%)** of order value.

### 8. Order Status

| Order Status | Orders | Share |
|---|---:|---:|
| Delivered | 2,183 | 87.32% |
| Returned | 195 | 7.80% |
| Cancelled | 122 | 4.88% |

### 9. Shipping Type Analysis

| Shipping Type | Orders | Share |
|---|---:|---:|
| Standard | 1,875 | 75% |
| Express | 625 | 25% |
| **Total** | **2,500** | **100%** |

Customers chose Standard shipping three times as often as Express.

## 📈 Overall Business Performance

| Metric | Value |
|---|---:|
| Gross Revenue | ₹7.12 million |
| Delivered Revenue | ₹6.20 million |
| Total Orders | 2,500 |
| Total Customers | 800 |
| Total Quantity Ordered | 6,727 |
| Average Order Value | About ₹2,846 |
| Return Rate | 7.80% |
| Cancellation Rate | 4.88% |

## 💼 Business Recommendations

1. **Investigate the 2026 decline:** Compare the same months across years by category, city, and channel to find what drove the fall.
2. **Reduce cancellations and returns:** These make up 12.68% of orders. Compare their rates by product, channel, and payment method to find causes.
3. **Plan by product role:** Keep high-revenue products such as Smart Watch in stock, and test bundles around high-volume products such as Face Wash.
4. **Protect the Mobile App channel:** Track its conversion and order value, and test targeted campaigns.
5. **Study repeat purchases:** Check order frequency in each customer segment before designing loyalty offers.
6. **Keep digital payments smooth:** Monitor UPI, the most used method by order value.

## 🧮 DAX Measures and Calculated Column

### Total Revenue

```dax
Total Revenue =
SUMX(
    Order_Items,
    Order_Items[quantity] *
    Order_Items[unit_price] *
    (1 - Order_Items[discount_pct])
)
```

Gross revenue after discounts.

### Delivered Revenue

```dax
Delivered Revenue =
CALCULATE(
    [Total Revenue],
    Orders[order_status] = "Delivered"
)
```

Revenue from delivered orders only.

### Return Rate

```dax
Return Rate =
DIVIDE(
    CALCULATE(
        DISTINCTCOUNT(Orders[order_id]),
        Orders[order_status] = "Returned"
    ),
    [Total Orders],
    0
)
```

### Cancellation Rate

```dax
Cancellation Rate =
DIVIDE(
    [Canceled Orders],
    [Total Orders],
    0
)
```

### Total Orders

```dax
Total Orders =
DISTINCTCOUNT(Orders[order_id])
```

### Total Customers

```dax
Total Customers =
DISTINCTCOUNT(Customers[customer_id])
```

Counts customers in the Customers table.

### Units Sold

```dax
Units Sold =
SUM(Order_Items[quantity])
```

Total units ordered. The model also has a `Total Quantity` measure with the same calculation.

### Products Sold

```dax
Products Sold =
DISTINCTCOUNT(Order_Items[product_id])
```

### Average Order Value

```dax
Average Order Value =
DIVIDE([Total Revenue], [Total Orders], 0)
```

### Best Selling Product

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

Returns the product with the most units ordered.

### Calculated Column: YearMonthSort

```dax
YearMonthSort =
YEAR(DateTable[Date]) * 100 +
MONTH(DateTable[Date])
```

Keeps months in chronological order in visuals.

## 📁 Project Structure

```text
E-Commerce-Sales-Analysis/
│
├── EXCEL/
│   └── Book1.xlsx
├── POWERBI/
│   └── project1.pbix
├── PYTHON/
│   └── main.py
├── SQL/
│   └── Ecommerce_Analysis.sql
├── 05_Dashboard_Screenshots/
│   ├── DASHBOARD_Screenshot 1.png
│   ├── DASHBOARD_Screenshot 2.png
│   ├── DASHBOARD_Screenshot 3.png
│   └── DASHBOARD_Screenshot 4.png
└── README.md
```

## 🔍 Skills Demonstrated

- Data cleaning and quality checks
- Exploratory data analysis
- SQL joins, aggregations, and window functions
- Python analysis with pandas and NumPy
- Data modelling and DAX
- Dashboard design and business reporting

## 👨‍💻 Author

**Yugal Tiwari**

B.Tech – Information Technology (Data Science)

Interested in Data Analytics, Business Intelligence, and Data-Driven Decision Making.
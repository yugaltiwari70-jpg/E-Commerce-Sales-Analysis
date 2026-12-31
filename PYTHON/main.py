"""E-Commerce Sales Analysis: data quality checks, revenue, profit and discounts."""
import pandas as pd
import numpy as np

file = "ecommerce_data_analysis/Book1.xlsx"

df = pd.read_excel(file)

print(df.head())

df = pd.read_excel(file,sheet_name="order_items")

print(df.head())
print(df.columns)
print(df.shape)
print(df.info())
print(df.isnull().sum())
print("duplicate rows:",df.duplicated().sum())
print(df.describe())
print(df.nunique())
print(df.dtypes)
print("quantity values:")
print(sorted(df["quantity"].unique()))
print("\n unit price values:")
print(sorted(df["unit_price"].unique()))
print("\n discount values")
print(sorted(df["discount_pct"].unique()))

print("Invalid Quantity:")
print(df[df["quantity"] <= 0])

print("Invalid Unit Price:")
print(df[df["unit_price"] <= 0])

print("Invalid Discount:")
print(df[(df["discount_pct"] < 0) | (df["discount_pct"] > 0.20)])

df["revenue"] = (
    df["quantity"]*
       df["unit_price"]*
       (1-df["discount_pct"])
)
print(df[["order_id","quantity","unit_price","discount_pct","revenue"]].head())
total_revenue = df["revenue"].sum()
print("\n total revenue:",total_revenue)
print(df["revenue"].mean())

product_revenue = df.groupby("product_id")["revenue"].sum()
print(product_revenue.sort_values(ascending = False))

top_5_products = product_revenue.sort_values(ascending=False).head(5)
print(top_5_products)

product_contribution = (product_revenue/total_revenue)*100
print(product_contribution.sort_values(ascending=False))

all_sheets = pd.read_excel(file,sheet_name = None)
print(all_sheets.keys())
for sheet_name,data in all_sheets.items():
    print(sheet_name,":",data.shape)

for sheet_name,data in all_sheets.items():
    print("\n Sheet Name:",sheet_name)
    print(data.info())


quantities = df["quantity"].to_numpy()
total_units = np.sum(quantities)
average_units = np.mean(quantities)
print("total unit sold:",total_units)
print("average units per order Item:",average_units)

quantity = df["quantity"].to_numpy()
price = df["unit_price"].to_numpy()
discount = df["discount_pct"].to_numpy()
revenue = quantity*price*(1-discount)
df["numpy_revenue"] = revenue
print(df[["order_id","quantity","unit_price","discount_pct","numpy_revenue"]].head())
print("total revenue:",np.sum(revenue))

print("pandas revenue:",df["revenue"].sum())
print("numpy revenue:",np.sum(df["numpy_revenue"]))
print("difference:",abs(
    df["revenue"].sum() - np.sum(df["numpy_revenue"])
))

product_analysis = df.groupby("product_id")["numpy_revenue"].sum()
print(product_analysis.sort_values(ascending = False).head(10))

# discount analysis
discount_analysis = df.groupby("discount_pct")["numpy_revenue"].agg(
    ["sum", "mean", "count"]
)

print(discount_analysis)

df["selling_price"] = df["unit_price"]*(1-df["discount_pct"])
discount_comparison = df.groupby("discount_pct")[["unit_price","quantity","numpy_revenue"]].mean()
print(discount_comparison)

products = all_sheets["products"]
df = df.merge(
    products[["product_id","unit_cost"]],on = "product_id",how = "left")
print(df[["product_id","unit_price","unit_cost"]].head())

df["profit"] = ((df["unit_price"]*(1-df["discount_pct"])-df["unit_cost"])*df["quantity"])
print("total profit:",df["profit"].sum())
profit_analysis = df.groupby("discount_pct")["profit"].agg(["sum","mean","count"])
print(profit_analysis)

product_profit = df.groupby("product_id")["profit"].sum()
top_5_products = product_profit.sort_values(ascending = False).head(5)
print(top_5_products)

df = df.merge(products[["product_id","category"]],on = "product_id",how = "left")
category_profit = df.groupby("category")["profit"].sum()
print(category_profit.sort_values(ascending=False))

orders = all_sheets["orders"]
df = df.merge(orders[["order_id","order_date"]],on="order_id",how = "left")
df["order_date"] = pd.to_datetime(df["order_date"],dayfirst=True)

df["month"] = df["order_date"].dt.to_period("M")
monthly_analysis = df.groupby("month").agg(
    total_revenue=("numpy_revenue", "sum"),
    total_profit=("profit", "sum")
)

print(monthly_analysis)

# extract best revenue month
best_revenue_month = monthly_analysis["total_revenue"].idxmax()
best_profit_month = monthly_analysis["total_profit"].idxmax()
print("best revenue month:",best_revenue_month)
print("best profit month:", best_profit_month)
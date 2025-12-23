📦 E-commerce Return Rate Reduction Analysis
📌 Project Overview

Product returns are a major challenge for e-commerce businesses as they increase logistics costs, impact inventory planning, and reduce profitability.
This project analyzes historical e-commerce transaction data to identify return patterns, high-risk products, and operational drivers of returns using data analytics, machine learning, SQL, and Power BI.

🎯 Objectives
Analyze return behavior across product categories, geography, pricing, and delivery speed

Calculate return-related business KPIs using SQL

Predict return probability using a machine learning model

Identify high-risk products and categories

Visualize insights through an interactive Power BI dashboard

🗂 Dataset
Brazilian E-Commerce Public Dataset (Olist)
Source: Kaggle

Orders

Order items

Products

Customers

Returns were derived using order status (canceled, unavailable).

🛠 Tools & Technologies
Python: Pandas, NumPy, Seaborn, Scikit-learn

SQL (MySQL): KPI analysis and aggregation

Power BI: Interactive dashboard

Jupyter Notebook

GitHub for version control

🔄 Project Workflow
Data Preparation

Merged multiple datasets into a single analytical table

Created return indicator from order status

Engineered delivery time feature

Exploratory Data Analysis (EDA)
Category-wise return analysis

Region-wise return trends

Price and delivery impact on returns

Log-scaled visualizations for skewed data

SQL Analysis
Overall return rate

Return rate by category and state

Price band vs returns

Delivery speed vs returns

Predictive Modeling

Logistic Regression model

Handled class imbalance using class weights

Used probability-based risk scoring instead of hard predictions

Power BI Dashboard
KPIs: Total Orders, Total Returns, Return Rate

Category-level and regional insights

Interactive slicers for analysis

📊 Key Insights
Return rates vary significantly across product categories

Delayed deliveries are associated with higher return probability

High-priced products show higher return risk

Probability-based modeling is more effective for rare return events

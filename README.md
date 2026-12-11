# Retail Sales & Marketing Performance Analytics

An end-to-end data analytics project focused on analyzing retail sales, profitability, customer behavior, product performance, and marketing channel performance using Python, SQL, and Power BI.

## Project Overview

The objective of this project is to transform raw retail data into meaningful business insights and support data-driven decision-making.

The analysis covers sales trends, profitability, customer segmentation, product performance, regional performance, discounts, and marketing channels.

## Tools & Technologies

- **Python:** Data cleaning, exploratory data analysis (EDA), data manipulation and visualization.
- **Pandas & NumPy:** Data processing and analysis.
- **Matplotlib:** Data visualization.
- **PostgreSQL:** SQL analysis, aggregations, joins, CTEs, window functions, subqueries and business KPI calculations.
- **Power BI:** Interactive dashboards, KPI reporting, data modeling and business insights.
- **Git & GitHub:** Version control and project documentation.

## Dataset Overview

The project uses multiple related datasets:

| Dataset | Records |
|---|---:|
| Retail Sales / Orders | 138,116 |
| Order Items | 397,569 |
| Product Catalog | 1,175 |
| Customer Master | 25,000 |

The order-level sales dataset contains 138,116 unique orders and 24,911 unique customers with orders.

The data covers seven currencies: AED, AUD, CAD, EUR, GBP, INR and USD.

## Project Workflow

### 1. Data Cleaning & Validation — Python

- Inspected dataset structure, data types and missing values.
- Checked duplicate records and unique identifiers.
- Validated financial calculations.
- Examined outliers and unusual transactions.
- Created additional analytical features such as month, day of week, order hour and age group.
- Documented data quality issues and assumptions.

### 2. Exploratory Data Analysis — Python

Performed analysis across five major areas:

- Overall Business Performance
- Sales Trend Analysis
- Product Performance
- Customer Analysis
- Regional & Marketing Analysis

### 3. SQL Business Analysis — PostgreSQL

Performed business analysis using:

- Aggregate functions and GROUP BY
- CASE statements
- Joins
- Common Table Expressions (CTEs)
- Window functions and ranking
- Subqueries
- LAG() for year-over-year comparisons

Analysis covered sales, profitability, customer segments, marketing channels, discounts, regions, time trends and product performance.

### 4. Interactive Dashboard — Power BI

Developed a four-page interactive dashboard:

1. Executive Overview
2. Sales & Marketing
3. Customer & Profitability
4. Product & Regional Analysis

The dashboard includes KPI reporting, trend analysis, comparisons and interactive filtering.

## Key Business Findings

- Electronics dominated the top 10 products by sales in USD.
- Organic Search led sales and total profit across all seven currencies in the dataset.
- The South region led sales in five out of seven currencies.
- The 36–45 age group recorded the highest sales in the age-group analysis; monetary comparisons across currencies require caution.
- Loyal customers accounted for 93.91% of USD sales according to the dataset's customer segment labels.
- Sales and profit performance varied across currencies between 2024 and 2025.

## Data Limitations & Assumptions

- Financial values are recorded in multiple currencies. Monetary figures are analyzed separately by currency and are not combined without foreign exchange conversion.
- Order-level and item-level financial totals do not fully reconcile for all orders. They are analyzed separately rather than forcing reconciliation.
- Marketing expenditure data is unavailable; therefore, actual marketing ROI, ROAS and customer acquisition cost cannot be calculated.
- Missing campaign and coupon information is retained as a distinct missing-data category where appropriate.
- Some customer classification fields require further validation before drawing strong behavioral conclusions.
- Analyses generally include all order statuses unless a query explicitly filters them.

## Repository Structure

```text
retail-sales-marketing-analytics/
│
├── python/
│   └── retail_sales_analysis.ipynb
│
├── sql/
│   └── retail_sales_marketing_analysis.sql
│
├── powerbi/
│   └── Retail Analytics Dashboard.pbix
│
├── screenshots/
│   ├── executive_overview.png
│   ├── sales_marketing.png
│   ├── customer_profitability.png
│   └── product_regional_analysis.png
│
├── data/
│
└── README.md
```

## Project Objective & Learning Outcomes

This project demonstrates an end-to-end analytics workflow, from data preparation and validation to SQL-based business analysis, interactive dashboard development and communicating business insights.

## Power BI Dashboard Preview

### 1. Executive Overview
![Executive Overview](screenshots/executive_overview.png)

### 2. Sales & Marketing
![Sales & Marketing](screenshots/sales_marketing.png)

### 3. Customer & Profitability
![Customer & Profitability](screenshots/customer_profitability.png)

### 4. Product & Regional Analysis
![Product & Regional Analysis](screenshots/product_regional_analysis.png)
It also demonstrates practical use of analytical techniques to investigate business performance and identify areas for further investigation.

## Author

**Data Analytics Portfolio Project**

Technologies: Python | PostgreSQL | Power BI | Pandas | NumPy | Matplotlib

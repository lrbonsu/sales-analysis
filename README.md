
# Retail Sales Performance Tracker

## Business Problem
A retail company needs visibility into sales performance across regions, products,
and salespeople to identify growth opportunities and underperforming areas.
This project builds an end-to-end sales analytics solution covering data pipeline,
SQL analysis, an interactive Excel dashboard, and a Tableau dashboard — giving
both technical and non-technical stakeholders the insights they need.

---

## Tools & Technologies
- **Python** — synthetic data generation, database setup
- **SQL (SQLite)** — business metrics, window functions, YoY growth analysis
- **Excel** — Power Query ETL, PivotTables, XLOOKUP, SUMIFS, what-if analysis
- **Tableau Public** — interactive dashboard with action filters
- **Libraries** — pandas, numpy, sqlite3

---

## Dataset
- **Source:** Synthetically generated using Python
- **Size:** 15,000 transactions | 3 years (2022-2024)
- **Scope:** 5 regions | 20 products | 4 categories | 10 salespeople
- **Built-in patterns:** Q4 seasonality, year-over-year revenue growth

---

## Project Structure

    sales-analysis/
    │
    ├── data/
    │   ├── sales_data.csv            # Raw synthetic dataset
    │   └── sales.db                  # SQLite database
    │
    ├── notebooks/
    │   ├── 01_setup.ipynb            # Data generation & database setup
    │   └── 02_sql_analysis.ipynb     # SQL queries & business metrics
    │
    ├── sql/
    │   └── sales_queries.sql         # All SQL queries
    │
    ├── dashboard/
    │   └── sales_dashboard.xlsx      # Excel dashboard
    │
    └── README.md

---

## Methodology

### 1. Data Generation
Generated a realistic 15,000 row retail sales dataset using Python with
built-in business patterns including Q4 seasonality, year-over-year revenue
growth, and category-based discount logic. Loaded into SQLite with three
tables — sales, salespeople, and products.

### 2. SQL Analysis
Wrote 10 queries covering business KPIs, revenue by region and category,
salesperson rankings, monthly trends, and quarterly growth. Used advanced
SQL including window functions (RANK, PARTITION BY, LAG), CTEs, and
multi-table JOINs to answer key business questions.

### 3. Excel Dashboard
Built a fully interactive Excel dashboard using:
- **Power Query** — loaded and transformed raw CSV data
- **PivotTables** — revenue by year, region, category, product, salesperson
- **XLOOKUP & SUMIFS** — dynamic product lookup tool and region-year matrix
- **What-if analysis** — revenue target scenario model
- **Slicers** — interactive filtering across all PivotTables simultaneously

### 4. Tableau Dashboard
Built an interactive Tableau dashboard with 5 views and action filters
allowing stakeholders to click any region, salesperson, or product to
filter the entire dashboard instantly.

---

## Key Findings

| Finding | Detail |
|---|---|
| Overall revenue | ~$4.2M across 15,000 transactions |
| YoY growth | Revenue grew 12% in 2023 and 18% in 2024 vs 2022 |
| Top region | North region leads total revenue |
| Top category | Electronics drives the highest revenue despite higher discounts |
| Top product | Laptop Pro 15 is the single highest revenue product |
| Seasonality | Q4 consistently outperforms other quarters across all years |
| Best salesperson | James Carter leads overall revenue rankings |

---

## Excel Dashboard Features

- 5 PivotCharts connected to interactive slicers
- Dynamic product lookup tool using XLOOKUP and SUMIFS
- Region-year revenue breakdown using SUMIFS
- What-if revenue target model — change growth % and see required transactions
- Dark themed professional layout

---

## Tableau Dashboard Features

- 3 KPI cards — total revenue, transactions, YoY growth
- Monthly revenue trend — all 3 years overlaid on one line chart
- Revenue by region with action filter
- Top 10 products by revenue with action filter
- Salesperson leaderboard with action filter by region color

---

## Business Recommendation

> Focus retention and upsell efforts on the North region and Electronics
> category which together drive the highest revenue. Q4 seasonality presents
> a reliable opportunity — increasing inventory and sales headcount in Q3
> to prepare for the Q4 surge could yield significant revenue upside.
> The what-if model suggests a 15% growth target in 2025 requires
> approximately 747 additional transactions at the current average deal size.

---

## Dashboards
Excel Dashboard: Available in dashboard/sales_dashboard.xlsx

Tableau Dashboard: [Retail Sales Performance Dashboard](https://public.tableau.com/app/profile/lynnetta.bonsu/viz/SalesPerformanceDashboard_17792053734370/Dashboard1)

---

## How to Run This Project

1. Clone the repo:

    git clone https://github.com/lrbonsu/sales-analysis.git
    cd sales-analysis

2. Install dependencies:

    pip install pandas numpy

3. Run notebooks in order:
   - 01_setup.ipynb
   - 02_sql_analysis.ipynb

4. Open dashboard/sales_dashboard.xlsx in Excel

5. View the live Tableau dashboard at the link above

---

## Author
Lynnetta Bonsu — [LinkedIn](https://www.linkedin.com/in/lrbonsu/) | [Tableau Public](https://public.tableau.com/app/profile/lynnetta.bonsu/vizzes) | [GitHub](https://github.com/lrbonsu)
# sales-analysis
# sales-analysis

# Supply Chain & Inventory Analysis
> ABC classification, stockout risk and dead-stock analysis for 120 SKUs across 5 warehouses (SQL).

## Overview
Inventory data for 120 SKUs in 5 warehouses (600 SKU-locations) is analysed to answer the three questions every supply-chain team asks daily: What will run out first? Where is cash stuck in slow stock? And which SKUs deserve close attention (ABC)?

## Business Questions
1. Which SKU-warehouses are below reorder level today?
2. How much capital is locked in dead stock (>6 months of demand)?
3. Which SKUs are A/B/C class by annual consumption value?
4. Which categories carry the best margins?

## Dataset
Simulated dataset generated for portfolio purposes (`data/products.csv` 120 SKUs, `data/inventory.csv` 600 SKU-warehouse rows): unit cost, selling price, stock, reorder level, monthly demand, lead time, stockout days. Not real company data.

## Tools Used
SQLite (SQL joins/window-style aggregation), Python (stdlib ABC classification + query runner), HTML + Chart.js dashboard.

## Key Findings
- ABC analysis: **33 A-class SKUs** (top consumption value) should get weekly review; 56 C-class SKUs can be reviewed monthly — one review rhythm for all wastes effort.
- **25 SKU-warehouse locations are below reorder level** right now — Q1 is the immediate purchase/transfer list, led by Delhi NCR.
- Dead stock (>6 months of demand) locks ₹21.03 Cr of capital across 185 locations — markdown or inter-warehouse transfer candidates (Q2).
- Highest average margin is Apparel at 48.4%, but Grocery/FMCG velocity (not margin %) is what drives their cash cycle.
- Lead times run 5–21 days; reorder levels in this dataset are set as ~1.2x lead-time demand, so any supplier delay beyond lead time shows up directly as stockout days.

## SQL Approach
- Below-reorder (stockout risk) list (Q1)
- Dead stock with capital locked (Q2)
- At-risk count by warehouse (Q3)
- Margin % by category (Q4)
- Annual consumption value per SKU (Q5, feeds ABC)
- Warehouse health summary (Q6)

## Repository Structure
- `README.md` — this file
- `data/products.csv` — 120 SKUs
- `data/inventory.csv` — 600 SKU-warehouse rows
- `data/data.db` — SQLite database
- `sql/queries.sql` — 6 analysis queries
- `sql/run_queries.py` — stdlib query runner
- `dashboard/index.html` — interactive dashboard
- `dashboard/agg_data.json` — dashboard aggregates (incl. ABC classes)

## How to Run
From the repo root: `python3 sql/run_queries.py`, or open `dashboard/index.html`.

## Recommendations
1. Review-risk list (Q1) every Monday; transfer stock from overstocked warehouses before ordering fresh.
2. Liquidate or transfer the 185 dead-stock locations to free ₹21.03 Cr.
3. Move A-class SKUs to weekly cycle-counts; relax C-class review to monthly.

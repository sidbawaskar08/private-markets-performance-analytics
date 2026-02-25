# Private Markets Fund Performance & Data Quality Analytics
### Strategy-Level Risk, Return & Data Integrity Assessment

---

## Project Overview

This project builds an end-to-end analytics workflow to evaluate private markets fund performance across strategies (Buyout, Infrastructure, Real Estate, Venture Capital).

The objective was to simulate how an analyst in Private Equity / Asset Management would:

- Validate performance data
- Measure risk-adjusted returns
- Detect statistical outliers
- Assess data completeness
- Translate insights into an executive dashboard

The project integrates Excel, PostgreSQL, and Power BI into a structured analytical pipeline.

---

## Business Context

Private markets performance evaluation requires more than average returns.

Investment teams must assess:

- Risk (volatility)
- Risk-adjusted return
- Fund distribution dispersion
- Data quality (missing IRR)
- Statistical outliers

This project demonstrates how raw fund-level data can be transformed into strategy-level performance intelligence suitable for investment committee review.

The focus is on **performance analytics methodology**, not investment recommendation.

---

## Workflow & Tools

### 1️⃣ Excel - Statistical Modelling & Data Validation
Excel was used as the initial analytical layer.

Performed:
- Strategy-level Average IRR (AVERAGEIFS)
- Strategy-level IRR Standard Deviation (STDEV.S with conditional logic)
- Z-Score calculation per fund: Z=IRR-Strategy Avg/Strategy StdDev	​
- Outlier Flagging (|Z| > 2)
- Missing IRR % calculation
- Risk-adjusted IRR computation
- Validation of statistical outputs

Excel acted as:
- The modelling layer.
- The reconciliation layer before SQL import

---

### 2️⃣ PostgreSQL – Aggregation & Statistical Validation
Imported structured dataset into PostgreSQL.

Executed analytical queries including:
- Strategy-level aggregation:
  - COUNT(*)
  - AVG(net_irr_percent)
  - STDDEV(net_irr_percent)
  - Missing IRR count using FILTER clause
  - Missing IRR percentage computation
  - Outlier detection using Z-score logic
  - Validation of Excel statistical outputs

This demonstrates:
- SQL analytical querying
- GROUP BY modelling
- Statistical validation inside a database environment
- Reconciliation between Excel and SQL results

---

### 3️⃣ Power BI – Executive Performance Dashboard
Built an investment-style dashboard including:

- KPI Cards
- Total Funds
- Average IRR
- Missing IRR %
- IRR Standard Deviation
- Risk Adjusted IRR
- Strategy Analysis
- Average IRR by Strategy (bar chart)
- Missing IRR % by Strategy (data quality view)
- Risk vs Return scatter (volatility vs average IRR, bubble sized by fund count)
- Trend Analysis
- Vintage Year performance trend by strategy
- Interactive Controls
- Geography slicer
- Fund Status slicer
- Vintage Year slicer

The dashboard presents:
- Performance dispersion
- Risk positioning
- Data integrity exposure
- Strategy-level benchmarking

This replicates a simplified Investment Committee view.

---

## Key Analytical Findings

- Buyout delivered highest average IRR with moderate volatility.
- Infrastructure exhibited lowest dispersion (defensive profile).
- Venture Capital and Real Estate displayed similar volatility with lower returns.
- Data completeness remained above 95% across strategies.
- Limited statistical outliers detected using ±2 Z-score threshold.

---

## Technical Skills Demonstrated

- Statistical modelling in Excel
- Conditional aggregation (AVERAGEIFS / STDEV.S logic)
- Z-score based anomaly detection
- SQL GROUP BY analytics
- FILTER clause usage in PostgreSQL
- Cross-tool validation (Excel vs SQL)
- DAX-based KPI modelling
- Executive dashboard design
- Financial performance interpretation

---

## Architecture

Excel → PostgreSQL → Power BI

This project reflects a structured private markets analytics workflow from raw dataset to executive reporting.

---

#Folder Structure

Private-Markets-Performance-Analytics/
- data/Private_Markets_Fund_Performance_Dataset.csv
- excel/private_markets_fund_performance.xlsx
- sql/private_markets_analysis.sql
- powerbi/private_markets_performance_dashboard.pbix
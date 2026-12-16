# Delhi Rental Market — SQL Data Cleaning & Business Analysis

## Project Overview
An end-to-end **MySQL** portfolio project analyzing **6,217 cleaned residential rental listings** across Delhi (`cleaned_listings`). This project covers raw data cleaning, schema standardization, feature engineering (`rent_per_sqft`), and **10 business-driven SQL queries** examining rental pricing, BHK configurations, locality supply, security deposit ratios, and luxury vs. budget segments.

## Repository Structure
* `delhi_rental_market_analysis.sql` — Complete SQL script containing both the data cleaning pipeline and all 10 analytical queries.
* `screenshots/` — MySQL Workbench query and result grid outputs (`q01.png` – `q10.png`).

## SQL Concepts Applied
* **Data Cleaning & Preparation:** Duplicate removal, string parsing, data type casting, handling nulls/zeros, and creating derived metrics (`rent_per_sqft`).
* **Aggregations & Filtering:** `GROUP BY`, `WHERE` vs. `HAVING` (sample-size thresholding), multi-column sorting (`ORDER BY`), and `LIMIT`.
* **Conditional Aggregation:** `AVG(CASE WHEN ...)` for side-by-side comparison across furnishing categories.
* **Window Functions:** `SUM(COUNT(*)) OVER ()` for calculating dataset-wide market share percentages without collapsing rows.
* **Financial Ratios:** Deposit-to-rent multiples (`AVG(security_deposit) / AVG(rent)`).

---

## Business Questions & Query Results

### 1. Top Most Expensive Localities by Average Rent
![Question 1 Result](screenshots/q01.png)

### 2. Average Rent & Size Across BHK Configurations
![Question 2 Result](screenshots/q02.png)

### 3. Impact of Furnishing Status on Monthly Rent
![Question 3 Result](screenshots/q03.png)

### 4. Furnished vs. Unfurnished Rent Comparison Across Major Localities (`CASE WHEN`)
![Question 4 Result](screenshots/q04.png)

### 5. High-Inventory Budget-Friendly Localities (Rent ≤ ₹15,000/month)
![Question 5 Result](screenshots/q05.png)

### 6. Highest Rate per Sq. Ft. Among High-Volume Localities (`HAVING COUNT(*) >= 20`)
![Question 6 Result](screenshots/q06.png)

### 7. Security Deposit-to-Monthly Rent Ratio Across Property Types
![Question 7 Result](screenshots/q07.png)

### 8. Market Share (%) by Property Type (`OVER ()` Window Function)
![Question 8 Result](screenshots/q08.png)

### 9. Complete Residential Pricing & Area Ladder (1 RK to 4 BHK)
![Question 9 Result](screenshots/q09.png)

### 10. Top Luxury Rental Hubs (Rent ≥ ₹1,00,000/month)
![Question 10 Result](screenshots/q10.png)

---

## Key Business Insights
* **Security Deposit Norms:** Independent Floors follow Delhi's standard **2-month** deposit norm (`1.99x` monthly rent), Society Apartments require lower upfront cash (`1.56x`), while ultra-luxury Independent Houses average **`3.11x`** monthly rent upfront.
* **Sample-Size Filtering Matters:** Filtering for localities with at least 20 listings (`HAVING COUNT(*) >= 20`) prevents single ultra-luxury listings from skewing per-square-foot rankings.
* **Clear Market Segmentation:** Budget inventory (under ₹15,000/month) concentrates in high-supply corridors, while ₹1,00,000+/month luxury inventory clusters in established South and Central Delhi neighborhoods.

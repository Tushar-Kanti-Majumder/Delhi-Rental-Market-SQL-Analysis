# Delhi Rental Market — SQL Data Cleaning & Business Analysis

## Project Overview
An end-to-end **MySQL** portfolio project built on the Delhi residential rental dataset (`makaan_data_700pages`). The workflow spans two complete phases:
1. **Data Cleaning & Feature Engineering:** Transforming raw, messy web-scraped property listings into a structured, analysis-ready table (`cleaned_listings` with **6,217 verified records**).
2. **Exploratory Business Analysis:** Answering **10 business-driven SQL questions** covering locality pricing, BHK configurations, furnishing premiums, security deposit norms, market share, and luxury vs. budget segments.

## Repository Structure
* `delhi_rental_market_analysis.sql` — Complete SQL script containing both Phase 1 (Data Cleaning & Transformation) and Phase 2 (10 Business Analysis Queries).
* `Q01.png` – `Q10.png` — MySQL Workbench query and result grid outputs for all 10 business questions.

---

## Phase 1: Data Cleaning & Transformation Pipeline
Raw real estate listings contained text-formatted currency strings, mixed area units, embedded room counts, trailing whitespace, and duplicate entries. Before running any analysis, the raw dataset was cleaned into `cleaned_listings` (`6,217` rows) through the following SQL pipeline:

1. **Deduplication:** Identified and removed duplicate property listings so repeated scrapes did not inflate locality supply or skew average rents.
2. **Numeric Price & Security Deposit Parsing:** Stripped currency symbols, commas, and text suffixes (`L`, `Cr`, `/month`) and cast `rent` and `security_deposit` into clean numeric columns.
3. **Floor Area Standardization (`area_sqft`):** Cleaned string-based size values and standardized measurements into numeric square feet (`area_sqft`), removing invalid/zero-area records.
4. **Room Configuration Extraction (`bhk` & `size_unit`):** Parsed property titles/size strings to separate the numeric room count (`bhk`: `1`, `2`, `3`, `4`, etc.) from the unit type (`size_unit`: `BHK` vs. `RK`).
5. **Categorical & Locality Standardization:** Trimmed whitespace and standardized `locality`, `property_type` (`Independent Floor`, `Apartment`, `Independent House`, etc.), and `furnishing` status (`Furnished`, `Semi-Furnished`, `Unfurnished`).
6. **Feature Engineering (`rent_per_sqft`):** Created a derived per-square-foot pricing metric (`rent / area_sqft`) to enable fair apples-to-apples valuation comparisons across different home sizes.

---

## SQL Concepts Applied
* **Data Cleaning & DDL/DML:** Deduplication, string manipulation (`TRIM`, `REPLACE`, `SUBSTRING_INDEX`), type casting (`CAST`), `NULL`/zero handling, and derived column creation (`rent_per_sqft`).
* **Aggregations & Filtering:** `GROUP BY`, `WHERE` vs. `HAVING` (sample-size thresholding), multi-column sorting (`ORDER BY`), and `LIMIT`.
* **Conditional Aggregation:** `AVG(CASE WHEN ...)` for side-by-side comparison across furnishing categories.
* **Window Functions:** `SUM(COUNT(*)) OVER ()` for calculating dataset-wide market share percentages without collapsing rows.
* **Financial Ratios:** Deposit-to-rent multiples (`AVG(security_deposit) / AVG(rent)`).

---

## Phase 2: Business Questions & Query Results

### 1. Top Most Expensive Localities by Average Rent
![Question 1 Result](Q01.png)

### 2. Average Rent & Size Across BHK Configurations
![Question 2 Result](Q02.png)

### 3. Impact of Furnishing Status on Monthly Rent
![Question 3 Result](Q03.png)

### 4. Furnished vs. Unfurnished Rent Comparison Across Major Localities (`CASE WHEN`)
![Question 4 Result](Q04.png)

### 5. High-Inventory Budget-Friendly Localities (Rent ≤ ₹15,000/month)
![Question 5 Result](Q05.png)

### 6. Highest Rate per Sq. Ft. Among High-Volume Localities (`HAVING COUNT(*) >= 20`)
![Question 6 Result](Q06.png)

### 7. Security Deposit-to-Monthly Rent Ratio Across Property Types
![Question 7 Result](Q07.png)

### 8. Market Share (%) by Property Type (`OVER ()` Window Function)
![Question 8 Result](Q08.png)

### 9. Complete Residential Pricing & Area Ladder (1 RK to 4 BHK)
![Question 9 Result](Q09.png)

### 10. Top Luxury Rental Hubs (Rent ≥ ₹1,00,000/month)
![Question 10 Result](Q10.png)

---

## Key Business Insights
* **Security Deposit Norms:** Independent Floors follow Delhi's standard **2-month** deposit norm (`1.99x` monthly rent), Society Apartments require lower upfront cash (`1.56x`), while ultra-luxury Independent Houses average **`3.11x`** monthly rent upfront.
* **Sample-Size Filtering Matters:** Filtering for localities with at least 20 listings (`HAVING COUNT(*) >= 20`) prevents single ultra-luxury listings from skewing per-square-foot rankings.
* **Clear Market Segmentation:** Budget inventory (under ₹15,000/month) concentrates in high-supply corridors, while ₹1,00,000+/month luxury inventory clusters in established South and Central Delhi neighborhoods.

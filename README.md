# End-to-End Data Analysis Project: AdventureWorks Enterprise Performance & Churn Analysis

## 1. Project Overview
This project delivers an end-to-end Business Intelligence solution using the **Microsoft AdventureWorks** database. The goal is to analyze enterprise sales, identify manufacturing quality defects, and perform root-cause analysis on customer churn.

## 2. Data Engineering & SQL Server Pipeline
Before building any visuals, the data went through a rigorous ETL and cleaning process using **Microsoft SQL Server**:
* **Database Hosting:** Restored and hosted the OLTP `AdventureWorks2022` database on a local SQL Server instance.
* **Data Extraction & Querying:** Wrote complex SQL queries (using JOINs, CTEs, and Aggregations) to extract sales, shipping losses, and manufacturing scrap data.
* **Data Cleaning & Transformation:** 
  * Handled missing values and standardized data formats.
  * Filtered out unnecessary columns to optimize performance.
  * Engineered a custom customer status logic to define and isolate **"Churned"** customers based on purchase dates and activity.

## 3. Data Modeling & Power BI Development
The cleaned data was imported into **Power BI Desktop** to build a high-performance data model:
* **Star Schema:** Structured the model using fact and dimension tables.
* **Technical Challenge (Bidirectional Filtering):** Due to the deep normalization, isolated dimension tables (like Product Category) couldn't filter customer behavior. **Solution:** Adjusted cross-filter directions to **"Both"** between intermediate bridge tables to enable dynamic, bidirectional filtering across separate business domains.
* **DAX Calculations:** Created calculated columns and dynamic measures (e.g., Total Churned Customers, Churn Rate %, Distinct Customer Counts) to drive the visuals.

## 4. Dashboards & Insights Delivered
The dashboard consists of 3 comprehensive, interactive pages:
1. **Financial & Sales Performance:** Tracks $109.85M in revenue, shipping/freight costs, and geographical sales concentration.
2. **Production & Quality Analysis:** Monitors $359.95K in scrap costs and maps manufacturing defects using Pareto principles.
3. **Customer Behavior & Churn:** Tracks our 7% Churn Rate (1.37K lost customers) and breaks down retention metrics.

### 💡 The Ultimate Business Discovery:
By connecting the data model across pages, we proved that the **Bikes** category suffered the highest customer churn. Cross-referencing this with production data revealed that **Bikes** also incurred the highest financial scrap loss due to **"Color incorrect"** defects. *Insight:* Customers are leaving because of quality control issues on the assembly line.
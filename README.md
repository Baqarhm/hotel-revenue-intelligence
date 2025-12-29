# Hotel Revenue Intelligence & Demand Forecasting Dashboard

### 📊 Project Overview
Analyzed a dataset of **119,000+ booking records** to diagnose revenue leakage and occupancy trends. Designed an end-to-end data pipeline using **SQL for data extraction** and **Tableau for visualization**, identifying critical insights to optimize pricing strategies.

### 🛠️ Tech Stack
* **SQL (SQLite):** Complex queries using Window Functions (RANK, LEAD, LAG) and CTEs.
* **Tableau:** Interactive dashboarding for seasonality and cancellation analysis.
* **Tools:** DB Browser, Excel.

### 🔍 Key Findings
1.  **37% Cancellation Rate:** A significant portion of revenue is lost due to high cancellation rates in the "Online TA" segment.
2.  **Seasonal Volatility:** Identified a **15% revenue dip** in September despite high demand in August, suggesting an opportunity for dynamic pricing intervention.
3.  **Week-over-Week Growth:** Calculated rolling revenue metrics to track short-term volatility.

### 📈 Visuals
![Dashboard Screenshot](visuals/tableau3.png)
*(Note: This dashboard highlights the seasonal ADR trends and cancellation breakdown by market segment.)*

### 💻 How to Run
1.  **SQL Analysis:** Run the scripts in `sql/analysis.sql` using any SQL client (e.g., DB Browser for SQLite).
2.  **Dashboard:** Open the `visuals/` folder to view the static reports.

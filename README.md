# 🌍 Global-Supply-Chain-Risk-Analysis
An end-to-end data analytics project analyzing **5,000 global shipments** to uncover the primary drivers of supply chain disruptions, lead-time delays, and geopolitical risk across international ports and transport modes.

Built with **Python**, **MySQL**, and **Power BI**, this project covers data cleaning, feature engineering, exploratory data analysis (EDA), SQL business querying, and interactive dashboard.

## 🛠️ Tech Stack
| Layer | Tools Used |
| :--- | :--- |
| **Data Cleaning & EDA** | Python (`pandas`, `numpy`, `matplotlib`, `seaborn`, `sqlalchemy`) |
| **Database & SQL Analysis** | MySQL (`pymysql`, SQL aggregations, `CASE` segmentation, date formatting) |
| **Data Visualization** | Power BI (3-page interactive dashboard with slicers & decomposition tree) |

## 🔍 Key Insights
- **Extreme weather dominates disruptions:** Hurricane conditions caused a 100% disruption rate (990/990 shipments) and an average lead time of 54 days, followed by Storm (80% disruption rate, 19-day avg lead time). In contrast, Clear weather saw a 37% disruption rate and a 7-day average lead time.

- **Sea freight carries the longest delays:** While disruption rates are evenly distributed across modes (~61–62%), Sea shipments average 40 days of lead time compared to just 2 days for Air.

- **Top high-risk routes:** Busan -> Shanghai (62), Antwerp -> Busan (59), and Rotterdam -> Busan (59) recorded the highest disruption counts.

- **Textiles lead category disruptions:** Textiles experienced the highest disruption rate (64.85%), followed by Pharmaceuticals (61.13%), Automotive (60.48%), Perishables (60.26%), and Electronics (59.55%).
  
## 📊 Dashboard Preview
### Page 1: Executive Overview
![Executive Overview](https://github.com/Rakshiitha23/Global_Supply_Chain_Risk_Analysis/blob/main/Executive%20Overview.png)
   
### Page 2: Risk Analysis 
   ![Risk Analysis](https://github.com/Rakshiitha23/Global_Supply_Chain_Risk_Analysis/blob/main/Risk%20Analysis.png)
   
### Page 3: Logistics Analysis 
   ![Logistics Analysis](https://github.com/Rakshiitha23/Global_Supply_Chain_Risk_Analysis/blob/main/logistics%20Analysis.png)


# 🛠️ Tech Stack

## 🔄 End-to-End Data Analytics & Automation Flow

![ETL](https://img.shields.io/badge/ETL-Data%20Extraction%20%26%20Transformation-0A2540?style=for-the-badge)
➡️
![PostgreSQL](https://img.shields.io/badge/PostgreSQL-Data%20Warehouse-336791?style=for-the-badge&logo=postgresql&logoColor=white)
➡️
![Microsoft Excel](https://img.shields.io/badge/Microsoft%20Excel-Data%20Validation%20%26%20Analysis-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
➡️
![Power BI](https://img.shields.io/badge/Power%20BI-Interactive%20Dashboards-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
➡️
![n8n Automation](https://img.shields.io/badge/n8n-Workflow%20Automation-EA4B71?style=for-the-badge&logo=n8n&logoColor=white)
➡️
![Generative AI](https://img.shields.io/badge/Generative%20AI-AI%20Automation-7B3FE4?style=for-the-badge&logo=openai&logoColor=white)
➡️
![API](https://img.shields.io/badge/API-Data%20Integration-0A2540?style=for-the-badge)
➡️
![Gmail](https://img.shields.io/badge/Gmail-Email%20Integration-EA4335?style=for-the-badge&logo=gmail&logoColor=white)

# 📦 Supply Chain ETL Pipeline (SQL)

## 📌 Overview
This project implements an **end-to-end ETL (Extract, Transform, Load) pipeline** using SQL to process **supply chain transactional data** and **web access logs**.  
The pipeline cleans raw data, applies business rules, and generates **analytics-ready warehouse tables** and **aggregates**.

---

## 🔄 ETL Flow


---

## 1️⃣ Extract
- Raw CSV files are loaded into staging tables:
  - `stg_supply_chain`
  - `stg_access_logs`
- Uses `COPY` for fast bulk ingestion.

---

## 2️⃣ Transform
Key transformations include:
- Deduplication using window functions
- Data quality validation for shipping dates
- Feature engineering (shipping delay, delivery status)
- Business rule flags (late delivery, loyalty)
- Normalization of product names
- Risk identification using percentile logic

---

## 3️⃣ Load
- Clean data loaded into warehouse tables:
  - `dw_supply_chain_clean`
  - `dw_access_logs_clean`
- Analytical tables created:
  - Category-wise sales & views
  - Customer loyalty classification
  - High-risk high-value orders
  - Top profitable orders

---

## 📊 Use Cases
- Supply chain performance monitoring  
- Late delivery risk analysis  
- Customer loyalty segmentation  
- Sales vs product view analysis  

---

## ✅ Outcome
Delivers **clean, reliable, and business-ready datasets** for dashboards, reporting, and advanced analytics.

---

## 📁 Files
- `etl_pipeline.sql` – Full ETL logic
- `dw_supply_chain_clean.csv` – Clean warehouse output
- `dw_access_logs_clean.csv` – Aggregated access logs
- 
# Excel 
<img width="1058" height="634" alt="Excel_Dashboard" src="https://github.com/user-attachments/assets/8737ed7b-9ff5-4d11-8223-bd353cbbf468" />


# 📊 Supply Chain & Digital Engagement Analytics Power BI Dashboard

> **A dual-dashboard analytics solution providing a 360° view of customer behavior and logistics performance — from first click to final delivery.**

---

## 🚀 Project Overview

This project combines **Supply Chain Analytics** and **Digital Engagement Analytics** into a unified dashboard ecosystem.  
By analyzing **$14.26M in sales**, **44K orders**, and **60K+ digital interactions**, the dashboards uncover critical operational gaps and high-impact business opportunities.

🎯 **Goal:**  
Enable **Operations, Marketing, and Product teams** to make data-driven decisions by bridging the gap between **front-end user behavior** and **back-end fulfillment performance**.

---
## 📸 Dashboard Preview

| Supply Chain Performance | Digital Engagement |
|-------------------------|-------------------|
| 📦 Revenue & Delivery   | 🔥 User Heatmap   |
| 🌍 Geo Distribution    | 📈 View Trends    |

<img width="1130" height="638" alt="Screenshot 2026-02-26 143531" src="https://github.com/user-attachments/assets/32877105-32d7-4d6f-9ad0-543b795becb0" />
<img width="1128" height="633" alt="Screenshot 2026-02-26 143559" src="https://github.com/user-attachments/assets/ffa79407-81bc-4c62-8104-f18080e83f1a" />


## 🧩 Dashboards Included

### 🏭 1. Supply Chain Performance Dashboard
Designed for **Operations Managers & Logistics Analysts**

**Purpose:**  
Monitor fulfillment health, revenue performance, and delivery efficiency.

#### 🔑 Key Insights
- 🚨 **Late Deliveries:** 38K out of 44K orders (**54.83%**) delivered late  
- 💰 **Total Sales:** $14.26M  
- 📦 **Total Orders:** 44K  
- ⏱️ **Avg Delivery Time:** 3.5 Days  
- 📈 **Total Profit:** $1.56M (~11% margin)

#### 📊 Visuals
- Sales Trend Over Time  
- Delivery Status Breakdown  
- Top Performing Products  
- Category-wise Revenue Distribution  
- Geographic Order Density Map  

---

### 🌐 2. Digital Access & Engagement Dashboard
Built for **Marketing & Product Teams**

**Purpose:**  
Understand how users interact with the digital storefront and identify high-conversion opportunities.

#### 🔑 Key Insights
- 👀 **Total Product Views:** 60K  
- 🧍 **Unique Visitors:** 3K  
- 🕘 **Peak Hour:** 21:00 (9 PM)  
- 📅 **Peak Day:** Thursday  
- 🔥 **Most Viewed Product:** Perfect Fitness  

#### 📊 Visuals
- Monthly Unique View Trends  
- User Activity Heatmap (Day × Hour)  
- Most Viewed Products  
- Global Traffic Distribution Map  

---

## 🧠  Insight 

### ⚡ Performance Gap Identified
- 🏆 **Highest Sales Category:** Fishing (Supply Chain)
- 👁️ **Highest Viewed Product:** Perfect Fitness (Digital Engagement)

📌 **Insight:**  
Fitness products attract the most attention, but **Fishing products convert better**.

👉 This highlights an opportunity to:
- Improve fitness product conversion (pricing, UX, promotions)
- Replicate fishing category strategies across other product lines

---


### 🗺️ Analytics Capabilities
- ETL & Data Modeling  
- KPI Engineering  
- Time-Series Analysis  
- Geospatial Analysis  
- Heatmap & Funnel Analysis  

---

## 📈 Business Impact & Recommendations

### 🛠️ Operational Improvements
- **Fulfillment Audit:**  
  Investigate vendor performance, shipping partners, and warehouse delays
- **Logistics Optimization:**  
  Re-route shipments and expand fulfillment centers in high-density regions

### 🎯 Marketing Optimization
- **Campaign Timing:**  
  Schedule emails, notifications, and ads on **Thursday evenings (19:00–23:00)**
- **Conversion Boosting:**  
  Target high-view, low-conversion products with personalized offers

### 🌍 Regional Scaling
- Expand logistics infrastructure in **North & South America**
- Leverage emerging digital interest from **Europe & Asia**

---


# 🚀 DataCo GenAI Automation
## AI-Powered Business Summary & Supply Chain Risk Alert System

---

## 📌 Project Overview

This project builds an intelligent automation system using:

- **PostgreSQL** (SQL-based ETL & KPI queries)
- **n8n** (workflow automation)
- **GenAI (OpenRouter Chat Model)** for reasoning & summarization
- **Gmail / Slack APIs** for automated communication

The system converts structured business data into:

- 📊 Daily executive summaries  
- ⚠️ Automated supply chain risk alerts  
- 📈 Actionable business recommendations  

This project demonstrates the integration of **data engineering, automation, and AI-driven decision support**.

---

# 🧩 Business Problem

## Problem 1 – Leadership Does Not Open Dashboards Daily

Executives require:
- Automated daily insights  
- Plain-English explanations  
- Early risk detection  
- Recommended actions  

## Problem 2 – Supply Chain Risk Needs Immediate Alerts

Operations teams must be notified when:
- Late deliveries increase  
- Shipping delays exceed scheduled timelines  
- Same-Day shipments fail  

---

# 🏗️ System Architecture

## 1️⃣ Daily AI Business Summary Workflow
![WhatsApp Image 2026-02-28 at 21 10 03](https://github.com/user-attachments/assets/2594eee1-22bb-4529-bd5e-e20fb52ba694)

**Workflow Name:** `Daily_AI_Business_Summary_Static`

### Workflow Steps

1. Schedule Trigger (Daily 9:00 AM)
2. KPI SQL Query
3. Top 5 Products Query
4. Website Traffic Query
5. Code Node (Merge JSON)
6. AI Agent (Generate Business Summary)
7. Gmail Notification
!


## 2️⃣ Supply Chain Risk Alert Workflow
![WhatsApp Image 2026-02-28 at 21 10 29](https://github.com/user-attachments/assets/f4fe7670-e4d6-477d-bd6e-51a66300aaed)

**Workflow Name:** `Supply_Chain_Risk_Alert_Static`

### Workflow Steps

1. Schedule Trigger (Every 2 Hours)
2. Risk SQL Query
3. IF Condition (Check Risk Thresholds)
4. AI Agent (Generate Alert Explanation)
5. Slack / Email Notification

### Workflow Diagram
Schedule Trigger
↓
Risk SQL Query
↓
IF (Risk Detected?)
↓
AI Agent
↓
Slack / Email Alert

---

# 📊 Data Handling Logic

The dataset used is historical (static).  

To simulate real-time reporting:

- The system calculates `MAX(order_date)`
- Treats `(max_date - 1 day)` as “Yesterday”
- Compares with `(max_date - 2 days)` for trend analysis

This allows the automation to behave like a live production system.

---

# 📈 KPIs Used

## Supply Chain KPIs

- Total Sales
- Total Profit
- Profit Margin %
- Late Delivery %
- High Risk Orders
- Shipping Delay
- Top 5 Products

## Digital Engagement KPIs

- Total Website Views
- Unique Visitors

---

# 🤖 GenAI Integration

GenAI is used for:

- Business reasoning
- Risk interpretation
- Executive summarization
- Action recommendation

### AI Input

Structured JSON generated from SQL queries.

### AI Output

- Daily summary (≤140 words)
- Risk highlights
- 3 recommended actions
- Operational alert explanations

---

# 📄 Example AI Output

## Daily Summary

> Yesterday’s total sales reached ₹12.4M with an 18% profit margin.  
> Late deliveries increased to 21%, indicating operational pressure in shipping.

## Risks

- Rising late deliveries  
- Increasing Same-Day shipment delays  

## Recommended Actions

1. Review courier capacity  
2. Prioritize high-margin dispatch  
3. Audit Same-Day logistics workflow  

---

# 🛠️ Tech Stack

- PostgreSQL
- n8n
- OpenRouter Chat Model (GenAI)
- JavaScript (n8n Code Node)
- Gmail API
- Slack API

---

# 📈 Business Impact

## For Leadership
- No manual dashboard dependency
- Automated executive insights
- Clear, concise business communication

## For Operations
- Early detection of shipping issues
- Proactive intervention capability
- Reduced operational risk exposure

---

# 🎯 Skills Demonstrated

- SQL-based ETL & aggregation
- Business KPI modeling
- Workflow automation (n8n)
- AI prompt engineering
- Risk detection systems
- Executive-level insight generation

---

# 🚀 Future Enhancements

- Add anomaly detection thresholds
- Integrate predictive delay modeling
- Add region-wise performance monitoring
- Deploy with live streaming data
- Integrate with BI tools

---

# 🏁 Conclusion

This project demonstrates how structured business data combined with GenAI can:

- Automate executive reporting  
- Detect operational risks  
- Translate raw KPIs into strategic insights  

It integrates **data engineering, automation, and AI-driven decision intelligence** into a real-world business solution.

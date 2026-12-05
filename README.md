# 📊 Marketing Campaign Performance Analysis

**An end-to-end marketing analytics project evaluating advertising spend, customer acquisition efficiency, campaign profitability, and 90-day return on investment to support data-driven budget allocation.**

<p align="left">
  <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" />
  <img src="https://img.shields.io/badge/PostgreSQL-4169E1?style=for-the-badge&logo=postgresql&logoColor=white" />
  <img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" />
  <img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white" />
</p>

---

## 📑 Table of Contents

1. [Project Overview](#-project-overview)
2. [Business Problem](#-business-problem)
3. [Business Questions](#-business-questions)
4. [Dataset Description](#-dataset-description)
5. [Tools & Technologies](#️-tools--technologies)
6. [Project Workflow](#-project-workflow)
7. [Data Cleaning & Validation](#-data-cleaning--validation)
8. [Analysis](#️-analysis)
9. [Dashboard & Visualization](#-dashboard--visualization)
10. [Key Insights](#-key-insights)
11. [Business Recommendations](#-business-recommendations)
12. [Project Report](#-project-report)
13. [Conclusion](#-conclusion)
14. [Repository Structure](#-repository-structure)

---

## 📌 Project Overview

This project analyzes six months (January–June 2025) of advertising spend and customer signup data to evaluate marketing channel and campaign performance. Using Python, PostgreSQL, and Power BI, it examines  key marketing performance metrics, including:
- Click-Through Rate (CTR)
- Cost Per Click (CPC)
- Cost Per Signup
- Customer Acquisition Cost (CAC)
- Return on Ad Spend (ROAS)
- Return on Investment (ROI)
- Funnel Conversion Rates

## 🎯 Business Problem

The company spends a significant amount on advertising but lacks clarity on which marketing channels and campaigns generate paying customers. While some campaigns bring in high signups, only a small proportion convert into paid subscribers. Others generate fewer signups but attract customers who generate higher revenue. As a result, the company risks wasting its advertising budget on campaigns that fail to deliver profitable customers.

## ❓ Business Questions

**1. Spend and Engagement:** How is the ad budget distributed, and which channels and campaigns attract the most clicks at the lowest cost?

**2. Acquisition Efficiency:** What does it cost to acquire a signup and a paying customer (CAC) in each channel and campaign?

**3. Return on Investment:** Which campaigns are profitable within 90 days, based on revenue, ROAS and ROI?

**4. Customer Journey:** Where do users drop off between impression, click, signup and paid subscription, and how do monthly and annual plans compare?

**5. Trends and Baseline:** How do spend, CAC and ROAS change month to month, and how much growth comes from organic and referral sources?

**6. Budget Allocation:** Which campaigns should receive increased investment, reduced spending, or performance improvements?

## 📂 Dataset Description

**Source:** [Marketing Channel Performance – Data Career School](https://www.datacareerschool.com/datalabs/gallery/marketing-channel-performance-by-puskar-koirala-d6d8f8)

| Dataset | Description | Records |
|---|---|---:|
| `ad_spend.csv` | Daily advertising spend, impressions, and clicks by channel and campaign | 1,045 |
| `signups.csv` | Customer signup details, acquisition channel, campaign, subscription plan, and first 90-day revenue | 18,839 |

**Coverage:** January 1, 2025 – June 30, 2025

**Key information:**

- Advertising data includes date, channel, campaign, impressions, clicks, and spend.
- Signup data includes user ID, signup date, channel, campaign, subscription start date, plan, and revenue generated within the first 90 days.

The datasets are connected through marketing channel and campaign information to evaluate advertising performance against customer acquisition and revenue.

## 🛠️ Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data inspection, cleaning, transformation, and exploratory data analysis |
| PostgreSQL | Data aggregation, joins, business metrics calculation, and analytical queries |
| Power BI | Interactive dashboards, KPI visualization, and performance monitoring |

## 🔄 Project Workflow

The project follows three main phases, moving from raw data preparation to business analysis and visualization.

```mermaid
flowchart TD
    A["Raw CSV Datasets"] --> B["Python: Data Cleaning"]
    B --> C["Exploratory Data Analysis"]
    C --> D["Cleaned CSV Files"]
    D --> E["PostgreSQL: Data Loading"]
    E --> F["Aggregation and SQL Analysis"]
    F --> G["Nine Analysis-Ready Output Tables"]
    G --> H["Power BI Dashboard"]
    H --> I["Business Insights"]
    I --> J["Strategic Recommendations"]
```

### Phase 1: Python – Data Cleaning & EDA

- Loaded the advertising spend and customer signup datasets.
- Inspected data dimensions, data types, missing values, and duplicate records.
- Standardized date formats, channel names, and campaign labels.
- Corrected data types and prepared cleaned datasets.
- Performed exploratory analysis of advertising spend, engagement, signups, paying customers, and revenue.
- Calculated initial performance metrics to establish a baseline for further analysis.

### Phase 2: PostgreSQL – Data Analysis

- Loaded the cleaned datasets into PostgreSQL.
- Aggregated advertising and signup data separately before joining to maintain the correct level of detail.
- Used `GROUP BY`, aggregate functions, `JOIN`, and `LEFT JOIN` to combine summarized data.
- Calculated CTR, CPC, cost per signup, CAC, ROAS, and ROI.
- Used `CASE WHEN` to classify campaign profitability.
- Created nine analysis-ready output tables for Power BI.
- Reconciled SQL results with Python calculations to validate the analysis.

**Important:** The raw datasets have different levels of detail. Joining them directly would multiply advertising spend records and inflate the results approximately 488 times. Therefore, aggregation was performed before joining.

### Phase 3: Power BI – Dashboard Development

- Imported the nine SQL output tables into Power BI.
- Created separate dashboard pages for marketing spend and returns, and customer journey and trends.
- Developed KPI cards, comparative charts, funnel visualizations, and monthly trend analysis.
- Presented campaign profitability and acquisition efficiency to support budget allocation decisions.

## 🧹 Data Cleaning & Validation

Data preparation was performed in Python before loading the datasets into PostgreSQL.

**Cleaning activities:**

- Inspected dataset dimensions, column names, and data types.
- Identified missing values and duplicate records.
- Standardized date formats and corrected data types.
- Standardized marketing channel and campaign labels.
- Prepared separate cleaned CSV files for advertising spend and signup data.

**Validation activities:**

- Checked row counts and duplicate records.
- Verified relationships between channel and campaign fields.
- Checked for unexpected values and analytical inconsistencies.
- Compared Python calculations with PostgreSQL results.
- Confirmed that SQL outputs reconciled with the initial Python analysis.

**Detailed documentation:** [`Python Data Cleaning & EDA Notebook`](01_python/01_Python_Data_Cleaning_and_EDA.ipynb)

## 🗄️ Analysis (SQL & EDA)

The analysis combines exploratory data analysis in Python with business-focused SQL analysis in PostgreSQL.

**Python EDA covered:**
- Advertising spend and engagement by channel.
- Campaign-level clicks, impressions, and spend.
- Signup and paying customer distribution.
- Revenue and subscription conversion.
- Initial advertising return calculations.

**SQL analysis covered:**

- Channel-level and campaign-level performance.
- Advertising spend and engagement comparisons.
- Customer acquisition costs.
- Campaign profitability using ROAS and ROI.
- Customer conversion funnel analysis.
- Monthly performance trends by channel.
- Subscription plan distribution.
- Organic and referral acquisition baseline.

Nine summary tables were exported from PostgreSQL to support the Power BI dashboard.

**Explore the analysis:**
- [Python EDA Notebook](01_python/01_Python_Data_Cleaning_and_EDA.ipynb)
- [SQL Analysis Queries](02_sql/marketing_analysis_queries.sql)
- [SQL Output Tables](02_sql/outputs/)

## 📊 Dashboard & Visualization

An interactive Power BI dashboard was developed to present marketing performance across two pages.

### Page 1: Spend & Return

This page evaluates advertising investment, engagement, acquisition efficiency, and campaign profitability.

![Marketing Campaign Dashboard - Spend and Return](images/dashboard_page1_spend_and_return.png)

**Key areas covered:**
- Advertising spend distribution.
- Channel and campaign engagement.
- Cost per click and acquisition efficiency.
- Revenue generated from advertising.
- ROAS and ROI comparisons.
- Campaign profitability.

### Page 2: Customer Journey & Trends

This page focuses on customer conversion, subscription plans, monthly performance, and non-paid acquisition sources.

![Marketing Campaign Dashboard - Journey and Trends](images/dashboard_page2_journey_and_trends.png)

**Key areas covered:**
- Impression-to-click-to-signup-to-paid funnel.
- Signup-to-paid conversion rates.
- Monthly and annual subscription plan mix.
- Monthly advertising spend, CAC, and ROAS trends.
- Organic and referral customer acquisition.

**Dashboard file:** [`Marketing Campaign Dashboard.pbix`](03_power_bi/Marketing_Campaign_Dashboard.pbix)

## 💡 Key Insights

The analysis revealed the following findings:

**1. Advertising budget is concentrated in two channels.**

Paid Social (37.6%) and Paid Search (36.9%) account for approximately 74% of the total advertising budget of $124,886.

**2. Customer acquisition costs vary significantly across channels.**

Paid Search has the lowest CAC at $51 per paying customer, followed by Paid Social at $74 and Affiliate at $95. Display has the highest CAC at $2,057, compared with the overall paid average of $73.55.

**3. Advertising investment does not recover its cost within 90 days.**

The company spends $124,886 and generates $69,444 in revenue, resulting in a blended ROAS of 0.56. The average paid CAC is $73.55.

**4. Only two of six campaigns are profitable.**

Brand Search (ROAS 1.91) and Retargeting (ROAS 1.34) are the only profitable campaigns. Together, they consume 18.6% of advertising spend but generate 53.1% of advertising revenue.

**5. Most customer drop-off occurs between signup and payment.**

Only 11.9% of signups convert into paying customers. Conversion rates vary from approximately 21% for Brand and Generic Search to around 3% for Prospecting Video and Display Network.

**6. Low signup costs do not necessarily translate into efficient customer acquisition.**

Prospecting Video has a low cost per signup of $5.23 but a much higher CAC of $159 per paying customer.

**7. Overall marketing efficiency improves as Display spending is reduced.**

No channel reaches break-even in any month. However, reducing Display spending contributes to an improvement in blended ROAS from 0.54 in January to 0.60 in June.

**8. Organic and referral sources contribute significantly to customer acquisition.**

Together, they account for 24.7% of paying customers without direct advertising spend.

## 🚀 Business Recommendations

Based on the analysis, the following actions are recommended:

**1. Stop Display advertising.**

Display generates only $540 in revenue against $16,455 in advertising spend, resulting in a ROAS of 0.03. Stopping this investment could improve blended ROAS from 0.56 to approximately 0.64 and reduce paid CAC from $73.55 to approximately $64.

**2. Prioritize Brand Search and Retargeting.**

These are the only campaigns generating positive returns, with ROAS values of 1.91 and 1.34, respectively. They should be prioritized for carefully monitored budget increases.

**3. Reduce Prospecting Video investment.**

Its high CAC of $159 compared with approximately $41 in revenue per customer indicates poor acquisition economics. Reduce spending until signup-to-paid conversion improves.

**4. Improve Generic Search efficiency.**

Reduce its CPC from $1.62 to approximately $0.76 to reach the estimated break-even requirement, assuming conversion performance remains unchanged.

**5. Set a cost target for Finance Blogs.**

Bring CAC down from approximately $95 to $39 per paying customer, aligning acquisition cost with the revenue generated per customer.

**6. Protect organic and referral acquisition.**

These sources contribute 24.7% of paying customers without direct advertising costs. Maintaining and strengthening these acquisition sources can reduce dependence on paid advertising.

## 📑 Project Report

The complete analytical work is documented through the Python EDA notebook, PostgreSQL analysis queries, exported summary tables, and Power BI dashboard.

For a detailed understanding of the project:

- [Python Data Cleaning & EDA](01_python/01_Python_Data_Cleaning_and_EDA.ipynb)
- [SQL Analysis](02_sql/marketing_analysis_queries.sql)
- [SQL Analysis Outputs](02_sql/outputs/)
- [Power BI Dashboard](03_power_bi/Marketing_Campaign_Dashboard.pbix)

## 🏁 Conclusion

This project demonstrates how marketing performance can be evaluated beyond surface-level engagement metrics by connecting advertising investment with actual customer acquisition and revenue.

The analysis identifies significant differences in campaign profitability, highlights the gap between signup generation and paid conversion, and reveals that a substantial portion of advertising spend does not recover its cost within the first 90 days.

By combining Python, PostgreSQL, and Power BI, the project transforms raw marketing data into actionable business insights and provides a data-driven foundation for improving campaign performance and allocating advertising budgets more effectively.

## 📁 Repository Structure

```text
marketing-campaign-performance-analysis/
│
├── README.md
├── .gitignore
│
├── data/
│   ├── raw/
│   │   ├── ad_spend.csv
│   │   └── signups.csv
│   │
│   └── cleaned/
│       ├── ad_spend_clean.csv
│       └── signups_clean.csv
│
├── 01_python/
│   └── 01_Python_Data_Cleaning_and_EDA.ipynb
│
├── 02_sql/
│   ├── marketing_analysis_queries.sql
│   │
│   └── outputs/
│       ├── kpi_summary.csv
│       ├── channel_performance.csv
│       ├── campaign_performance.csv
│       ├── channel_spend_engagement.csv
│       ├── campaign_spend_engagement.csv
│       ├── funnel_by_campaign.csv
│       ├── monthly_trend_by_channel.csv
│       ├── plan_mix.csv
│       └── non-paid_baseline.csv
│
├── 03_power_bi/
│   ├── Marketing_Campaign_Dashboard.pbix
│   └── theme.json
│
└── images/
    ├── dashboard_page1_spend_and_return.png
    └── dashboard_page2_journey_and_trends.png
```

---

## 👩‍💻 Author

**Riya Gupta**  

**GitHub:** [riyagupta557](https://github.com/riyagupta557)

**LinkedIn:** [Add LinkedIn Profile URL](#)

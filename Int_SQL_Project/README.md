# SQL Intermediate Project - Sales & Customer Analytics

---

# Project Overview

This SQL project explores customer purchasing behavior for an e-commerce business.  
The analysis focuses on identifying high-value customers, understanding long-term cohort performance, and evaluating customer retention trends.

The project was built using PostgreSQL and includes segmentation analysis, cohort tracking, and churn analysis.

---

# Business Questions

The analysis aims to answer the following questions:

- Which customers generate the highest revenue?
- How do customer cohorts perform over time?
- Which customers are likely to churn?
- How can retention and customer value be improved?

---

# 1. Customer Segmentation Analysis

## Objective
Group customers based on lifetime value (LTV) to identify the most profitable customer segments.

## Analysis Performed
- Calculated total customer spending
- Divided customers into:
  - High-value
  - Mid-value
  - Low-value groups
- Compared revenue contribution across segments

### 🔎 SQL Query
[View SQL Query](1_customer_segmentation.sql)

### 💼 Visualization

![Customer Segmentation](images/1_customer_segmentation.png)

## 📊 Key Findings
- Top 25% of customers generated around 66% of total revenue
- Mid-tier customers contributed approximately 32%
- Low-value customers represented only a small percentage of overall revenue

## ✨ Business Recommendations
- Introduce VIP or loyalty programs for top customers
- Create personalized offers to increase mid-tier customer spending
- Develop re-engagement campaigns for low-value customers

---

# 2. Cohort Analysis

## Objective
Analyze customer behavior based on acquisition year to evaluate long-term revenue trends.

## Analysis Performed
- Grouped customers into cohorts by first purchase year
- Tracked revenue and customer count over time
- Compared performance across cohorts

### 🔎 SQL Query
[View SQL Query](2_cohort_analysis.sql)

### 💼 Visualization

![Cohort Analysis](/images/2_cohort_analysis.png)

## 📊 Key Findings
- Revenue per customer declined in newer cohorts
- Recent customer groups underperformed compared to earlier cohorts
- Customer acquisition decreased in 2023

## ✨ Business Recommendations
- Investigate causes of declining customer value
- Improve acquisition quality and retention strategies
- Replicate successful strategies from earlier high-performing cohorts

---

# 3. Customer Retention Analysis

## Objective
Identify churn behavior and evaluate customer retention patterns.

## Analysis Performed
- Measured customer inactivity periods
- Identified customers at risk of churning
- Compared retention trends across cohorts

### 🔎 SQL Query
[View SQL Query](3_retention_analysis.sql)

### 💼 Visualization

![Customer Retention](/images/3_retention_analysis.png)

## 📊 Key Findings
- Churn rates stabilized near 90% after several years
- Retention rates remained consistently low across cohorts
- New cohorts followed similar churn trends as older cohorts

## ✨ Business Recommendations
- Improve onboarding and early customer engagement
- Launch targeted win-back campaigns
- Build proactive churn detection systems

---

# Strategic Insights

## Customer Value Optimization
- Focus retention efforts on high-value customers
- Increase conversion from mid-tier customer segments

## Cohort Performance Improvement
- Strengthen acquisition quality
- Improve long-term engagement for newer customers

## Retention Strategy
- Detect churn risks earlier
- Reward loyalty through incentives and personalized campaigns

---

# Tools & Technologies

- PostgreSQL
- SQL
- DBeaver
- pgAdmin
- ChatGPT / Gemini(visualization assistance)

---

# Learning Outcome

This project helped strengthen practical SQL skills including:
- Common Table Expressions (CTEs)
- Window Functions
- Aggregations
- Cohort Analysis
- Customer Segmentation
- Business-Oriented Data Analysis

---

# Acknowledgment

This project was developed while following the free Intermediate SQL course by Luke Barousse.

The project structure and analytical concepts were inspired by his educational content, while the implementation, explanations, and presentation were rewritten and adapted as part of my own learning process.

## Resources
- [Luke Barousse YouTube Channel](https://www.youtube.com/@LukeBarousse)
- [Luke Barousse Website](https://lukebarousse.com/)
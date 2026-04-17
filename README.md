# Credit-risk-analysis
# 📊 Credit Risk Analysis — Loan Default Prediction

## 🚀 Project Overview

This project analyzes loan data to identify **key drivers of default risk** and build a **data-driven decision support system** for lending.

The goal is to help financial institutions (NBFCs) **reduce risk, improve approval decisions, and optimize pricing strategies**.

---

## 🧠 Problem Statement

Loan defaults directly impact profitability.
This project answers:

* What is the overall risk in the loan portfolio?
* Which borrowers are most likely to default?
* What factors drive high-risk lending?

---

## 🛠️ Tech Stack

* **Python (Pandas, Matplotlib)** — Data cleaning & EDA
* **SQL (MySQL)** — Business analysis & aggregation
* **Power BI** — Interactive dashboard & visualization

---

## 🔧 Data Preparation

* Handled missing values using median imputation
* Removed unrealistic outliers (age, employment length)
* Created key features:

  * **DTI Ratio (Debt-to-Income)**
  * **Age Bands**
  * **Income Bands**
  * **Interest Rate Buckets**

---

## 📊 Key Analysis (SQL + Python)

### 1. Portfolio Overview

* Total Loans: **32K+**
* Default Rate: **21.8%**

### 2. Loan Grade Risk

* Default rate increases sharply from **Grade A → G (~98%)**

### 3. DTI Impact

* Low DTI: ~15% default
* Medium DTI: ~70%
* High DTI: ~80%

👉 **Strongest predictor of default**

### 4. Loan Purpose Risk

* Highest: **Debt Consolidation (~28%)**
* Lowest: **Venture (~14%)**

### 5. Credit History Impact

* Prior defaulters: **~2x higher default rate**

---

## 📈 Power BI Dashboard

### 🔹 Executive Overview

* Portfolio KPIs (Loans, Default Rate, Avg Loan, Interest Rate)
* Default rate by loan grade, intent, and ownership

### 🔹 Risk Analysis

* DTI vs Default Risk
* Interest Rate vs Risk
* Age-based risk segmentation
* Credit history impact
* Heatmap (Home Ownership × Income)

---

## 📌 Key Insights

* Portfolio default rate is **21.8%**
* DTI > 0.3 leads to sharp increase in defaults (~70%+)
* Grade G loans are extremely risky (~98%)
* Borrowers with prior defaults show ~2x higher risk
* Debt consolidation loans carry the highest default risk

---

## 💡 Business Recommendations

* Avoid approving loans with **DTI > 0.3**
* Apply stricter checks for **prior defaulters**
* Adjust pricing for **high-risk loan grades**
* Monitor high-risk segments using dashboard

---

## 📷 Dashboard Preview
![Dashboard](Dashboard_page1.png)
![Dashboard](Dashboard_page2.png)
---

## 🎯 Conclusion

This project demonstrates how data analytics can be used to:

* Identify high-risk borrowers
* Improve lending decisions
* Reduce financial losses

---

## 👤 Author

**Abhinav Kataria**
Aspiring Data Analyst

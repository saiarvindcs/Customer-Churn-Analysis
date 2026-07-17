<div align="center">

# 📊 Customer Churn Analysis

### End-to-End Customer Churn Analysis using Python, PostgreSQL, and Power BI

</div>

<p align="center">

<img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white"/>
<img src="https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white"/>
<img src="https://img.shields.io/badge/NumPy-013243?style=for-the-badge&logo=numpy&logoColor=white"/>
<img src="https://img.shields.io/badge/PostgreSQL-336791?style=for-the-badge&logo=postgresql&logoColor=white"/>
<img src="https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black"/>
<img src="https://img.shields.io/badge/Matplotlib-11557C?style=for-the-badge"/>
<img src="https://img.shields.io/badge/Seaborn-4C72B0?style=for-the-badge"/>
<img src="https://img.shields.io/badge/Jupyter-F37626?style=for-the-badge&logo=jupyter&logoColor=white"/>

</p>

---------------------------


## 🌟 Project Highlights

- 📈 End-to-End Customer Churn Analysis
- 🐍 Data Cleaning & Analysis using Python
- 🗄️ Business Analysis using PostgreSQL
- 📊 Interactive Power BI Dashboard
- 💰 Revenue Impact Analysis
- 👥 Customer Segmentation
- 📉 Churn Trend Analysis
- 💡 Business Recommendations

------------------------------------------

## 📸 Dashboard Preview

The Power BI dashboard consists of six interactive pages designed to analyze customer churn, customer segmentation, retention, and revenue impact.
---------------------
## 📑 Table of Contents

- [Project Overview](#project-overview)
- [Business Problem](#business-problem)
- [Objectives](#objectives)
- [Tech Stack](#tech-stack)
- [Dataset](#dataset)
- [Project Structure](#project-structure)
- [Data Cleaning & Preprocessing](#data-cleaning--preprocessing)
- [Feature Engineering](#feature-engineering)
- [Exploratory Data Analysis](#exploratory-data-analysis-eda)
- [PostgreSQL Analysis](#postgresql-analysis)
- [Power BI Dashboard](#power-bi-dashboard)
- [Key Business Insights](#key-business-insights)
- [Business Recommendations](#business-recommendations)
- [Dashboard Screenshots](#dashboard-screenshots)
- [How to Run the Project](#how-to-run-the-project)
- [Future Improvements](#future-improvements)
- [License](#license)
- [Author](#author)

-------------------------------------------

## Project Overview

Customer churn is one of the biggest challenges for subscription-based businesses. Retaining existing customers is often more cost-effective than acquiring new ones.

This project analyzes customer churn data to identify the key factors influencing customer attrition. Using Python for data analysis, PostgreSQL for SQL-based business queries, and Power BI for interactive dashboards, the project uncovers customer behavior, revenue impact, retention patterns, and actionable business insights that can help improve customer retention strategies.


## Business Problem

Businesses lose significant revenue when customers discontinue their services. Understanding why customers churn is essential for improving customer satisfaction and maximizing long-term profitability.

The objective of this project is to analyze customer data, identify high-risk customer segments, evaluate revenue loss due to churn, and provide data-driven recommendations to improve customer retention.

## Objectives

- Analyze customer demographics and service usage.
- Identify factors contributing to customer churn.
- Perform data cleaning and feature engineering.
- Conduct exploratory data analysis (EDA).
- Perform SQL-based business analysis using PostgreSQL.
- Build an interactive Power BI dashboard.
- Measure revenue impact caused by churn.
- Provide actionable business recommendations for improving customer retention.

## Tech Stack

- **Programming Language:** Python
- **Data Analysis:** Pandas, NumPy
- **Data Visualization:** Matplotlib, Seaborn
- **Database:** PostgreSQL
- **Business Intelligence:** Power BI
- **Development Environment:** Jupyter Notebook, VS Code

## Dataset

This project uses the **Telco Customer Churn** dataset, which contains customer demographic information, service subscriptions, account details, and churn status.

The dataset includes information such as:

- Customer demographics
- Account information
- Service subscriptions
- Contract type
- Payment methods
- Monthly and total charges
- Customer tenure
- Churn status


## 📚 Dataset

**Source:** IBM Telco Customer Churn Dataset

This dataset is widely used for customer churn analysis and contains customer demographics, subscription details, account information, service usage, and churn status.


## Project Structure

```text
Customer-Churn-Analysis/
│
├── data/
├── notebooks/
├── sql/
├── powerbi/
├── reports/
├── output/
├── images/
├── src/
├── docs/
├── dashboard/
├── README.md
├── requirements.txt
└── .gitignore
```


## Data Cleaning & Preprocessing

The dataset was cleaned and prepared before analysis to ensure data quality and consistency.

The following preprocessing steps were performed:

- Checked for missing values and duplicates.
- Removed duplicate records.
- Corrected data types.
- Handled inconsistent values.
- Validated data quality.
- Performed outlier analysis.
- Exported the cleaned dataset for further analysis.


## Feature Engineering

To improve business analysis and visualization, several new features were created:

- Tenure Group
- Customer Value
- Customer Lifecycle
- Average Charge Per Month
- Basic Customer Lifetime Value (CLV)
- CLV Segment
- Cohort Month
- Senior Citizen Category

These engineered features enabled deeper customer segmentation, retention analysis, and revenue analysis.

## Exploratory Data Analysis (EDA)

Exploratory Data Analysis was performed using Pandas, Matplotlib, and Seaborn to understand customer behavior and identify churn patterns.

The analysis included:

### Univariate Analysis
- Customer demographics
- Contract distribution
- Payment methods
- Internet services
- Monthly charges
- Customer tenure

### Bivariate Analysis
- Churn by Contract Type
- Churn by Internet Service
- Churn by Payment Method
- Churn by Senior Citizen
- Churn by Partner
- Churn by Dependents
- Monthly Charges vs Churn
- Total Charges vs Churn
- Tenure vs Churn

### Multivariate Analysis
- Correlation analysis
- Customer segmentation
- Revenue analysis
- Churn trends across multiple business dimensions

## PostgreSQL Analysis

SQL analysis was performed using PostgreSQL to answer key business questions and validate insights obtained from Python.

The analysis included:

- Overall churn rate
- Churn by contract type
- Churn by payment method
- Churn by customer segment
- Revenue loss due to churn
- Revenue by contract type
- Revenue by payment method
- Customer tenure analysis
- Aggregate reports using GROUP BY
- Advanced SQL concepts including CTEs, Window Functions, CASE statements, Views, and Subqueries

## Power BI Dashboard

An interactive Power BI dashboard was developed to visualize customer churn trends and business performance.

The dashboard consists of six pages:

1. Executive Summary
2. Customer Segmentation
3. Churn Analysis
4. Cohort & Retention Analysis
5. Revenue Impact Analysis
6. Business Recommendations

The dashboard includes KPIs, interactive filters, charts, matrices, and business insights to support data-driven decision-making.


## Key Business Insights

The analysis revealed several important business insights:

- Customers with month-to-month contracts showed the highest churn rate.
- Customers using electronic check payments were more likely to churn.
- Customers without value-added services such as Tech Support and Online Security had higher churn rates.
- High-value customers contributed significantly to overall revenue, making their retention critical.
- Revenue loss due to customer churn highlighted the financial impact of poor customer retention.
- Customer segmentation helped identify high-risk customer groups requiring targeted retention strategies.

## Business Recommendations

Based on the analysis, the following recommendations can help reduce customer churn and improve customer retention:

- Encourage customers to move from month-to-month contracts to long-term plans through attractive offers.
- Provide incentives for customers using high-risk payment methods to switch to more reliable payment options.
- Promote value-added services such as Tech Support and Online Security to increase customer engagement.
- Focus retention campaigns on high-value customers to minimize revenue loss.
- Monitor newly acquired customers closely during their initial months to improve long-term retention.

## Dashboard Screenshots

### Executive Summary

![Executive Summary](images/01_Executive_Summary.png)

### Customer Segmentation

![Customer Segmentation](images/02_Customer_Segmentation.png)

### Churn Analysis

![Churn Analysis](images/03_Churn_Analysis.png)

### Cohort & Retention Analysis

![Cohort & Retention](images/04_Cohort_Retention_Analysis.png)

### Revenue Impact

![Revenue Impact](images/05_Revenue_Impact_Analysis.png)

### Business Recommendations

![Business Recommendations](images/06_Business_Recommendations.png)

 ## How to Run the Project

1. Clone this repository.
2. Install the required Python libraries using:

```bash
pip install -r requirements.txt
```

3. Open the Jupyter Notebook inside the `notebooks` folder.
4. Run the notebook to perform data cleaning, feature engineering, and exploratory data analysis.
5. Execute the SQL scripts inside the `sql` folder using PostgreSQL.
6. Open the Power BI dashboard (`.pbix`) inside the `powerbi` folder to explore the interactive visualizations.


## Future Improvements

- Build machine learning models for churn prediction.
- Deploy an interactive dashboard using Streamlit or Power BI Service.
- Integrate real-time customer data for continuous monitoring.
- Automate the data pipeline for regular dashboard updates.
- Enhance customer segmentation with advanced analytics techniques.

## 📄 License

This project is licensed under the MIT License.

## 👤 Author

C S Sai Aravind

- GitHub: https://github.com/saiarvindcs

## 🙏 Acknowledgements

- IBM for providing the Telco Customer Churn Dataset.
- Open-source Python community for the libraries used in this project.
- Microsoft Power BI for interactive business intelligence visualizations.

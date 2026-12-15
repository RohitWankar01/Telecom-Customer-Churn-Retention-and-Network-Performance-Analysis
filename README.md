# 📡 Telecom Customer Churn, Retention and Network Performance Analysis
### A SQL-Based Data Analytics Case Study

![SQL](https://img.shields.io/badge/SQL-Database%20Analysis-blue)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?logo=mysql&logoColor=white)
![Domain](https://img.shields.io/badge/Domain-Telecommunication-green)

## 1. Project Overview

This project focuses on analyzing customer churn, customer retention, estimated revenue loss and network performance in the telecommunication industry using MySQL.

The analysis explores customer subscription details, contract types, payment methods, monthly charges and customer tenure to identify patterns associated with customer churn.

Additionally, a simulated network performance dataset is integrated with customer data to evaluate network service quality, including download speed, upload speed, latency, packet loss and downtime.

The project demonstrates the practical application of SQL in solving business problems and supporting data-driven decision-making.

## Project Highlights

- 7,032 customer records analyzed
- 26.58% overall customer churn rate
- 73.42% customer retention rate
- 10 SQL business questions solved
- 3 relational database tables
- Customer churn and network performance analysis

## 2. Business Objectives

- Calculate overall customer churn and retention rates.
- Identify customer segments with higher churn rates.
- Analyze the relationship between contract types, payment methods and customer churn.
- Estimate monthly revenue loss associated with churned customers.
- Evaluate network performance across different geographical areas.
- Identify network service quality issues.
- Provide business recommendations for improving customer retention and service quality.

## 3. Tools and Technologies

| Tool / Technology | Purpose |
|---|---|
| SQL | Data querying and business analysis |
| MySQL | Relational database management |
| MySQL Workbench | Query execution and result visualization |
| CSV | Customer dataset storage |
| GitHub | Project documentation and version control |

## 4. Dataset Description

### Telecom Customer Dataset

| Parameter | Description |
|---|---|
| Dataset | Telco Customer Churn |
| File Format | CSV |
| Total Customer Records | 7,032 |
| Total Attributes | 21 |
| Target Attribute | Churn |

**Dataset Source:** [Telco Customer Churn – Kaggle](https://www.kaggle.com/datasets/blastchar/telco-customer-churn)

The dataset contains customer demographics, subscription details, contract types, payment methods, monthly charges, tenure and churn status.

### Network Performance Dataset

| Parameter | Description |
|---|---|
| Table Name | network_performance |
| Data Source | Manually generated simulated data |
| Total Records | 5 |
| Total Attributes | 9 |
| Network Areas | Pune, Mumbai and Nagpur |

The network dataset contains download speed, upload speed, latency, packet loss, downtime and recorded dates.

**Note:** The network performance records are simulated for educational and analytical purposes and do not represent actual telecom network measurements.

## 5. Database Schema

**Database Name:** `telecommunication`

The relational database consists of three tables:

| Table Name | Description | Records |
|---|---|---:|
| customers_raw | Original imported customer dataset | 7,032 |
| customers_cleaned | Validated customer data with corrected data types and constraints | 7,032 |
| network_performance | Simulated network performance measurements | 5 |

### Table Relationships

- The `customers_raw` table preserves the original imported dataset.
- The `customers_cleaned` table stores validated customer records.
- The `customerID` column acts as the primary key in the `customers_cleaned` table.
- The `customerID` column in `network_performance` acts as a foreign key referencing `customers_cleaned`.
- A one-to-many relationship enables combined customer and network performance analysis.
### Database Schema Diagram

![Database Schema](./Screenshots/database_%20schema.png)

## 6. Data Cleaning and Validation

The customer dataset was validated before performing business analysis.

The following data preparation steps were performed:

- Preserved the original customer dataset.
- Created a separate table for cleaned customer records.
- Checked for duplicate customer IDs.
- Checked for missing values in selected attributes.
- Checked for invalid negative numerical values.
- Corrected column data types.
- Applied primary key and foreign key constraints.

### Data Validation Summary

| Validation Parameter | Result |
|---|---:|
| Imported Customer Records | 7,032 |
| Duplicate Customer IDs | 0 |
| NULL Values in Selected Attributes | 0 |
| Invalid Negative Numerical Values | 0 |
| Attributes with Corrected Data Types | 4 |
| Final Customer Records | 7,032 |

## 7. SQL Concepts Implemented

- Data Definition Language (DDL)
- Data Manipulation Language (DML)
- CREATE, ALTER and INSERT
- Primary Key and Foreign Key
- Aggregate Functions – COUNT(), SUM() and AVG()
- WHERE and HAVING Clauses
- GROUP BY and ORDER BY
- INNER JOIN and LEFT JOIN
- Subqueries
- Window Functions – RANK()
- NULL Value Handling
- Arithmetic Operations
- Data Cleaning and Validation

## 8. SQL Business Questions

| No. | Business Question | SQL Concepts |
|---:|---|---|
| 1 | Calculate the overall customer churn rate and retention rate. | COUNT, SUM |
| 2 | Analyze customer churn rate based on contract type. | GROUP BY, ORDER BY |
| 3 | Calculate estimated monthly revenue loss due to customer churn for each contract type. | SUM, COUNT, WHERE |
| 4 | Compare average monthly charges and tenure of churned and retained customers. | AVG, GROUP BY |
| 5 | Identify payment methods with a churn rate higher than the overall customer churn rate. | Subquery, HAVING |
| 6 | Rank network areas based on average download speed. | AVG, RANK |
| 7 | Identify network areas experiencing high downtime. | SUM, GROUP BY, ORDER BY |
| 8 | Compare average network performance between DSL and Fiber optic customers. | INNER JOIN, AVG |
| 9 | Identify internet customers without network performance records. | LEFT JOIN, IS NULL |
| 10 | Analyze churned and retained customers experiencing poor network quality. | INNER JOIN, COUNT, SUM |

The complete SQL queries, output screenshots, explanations and key findings are available in the project documentation.

## 9. Key Findings

### Customer Churn and Retention

| Key Performance Indicator | Result |
|---|---:|
| Total Customers | 7,032 |
| Churned Customers | 1,869 |
| Retained Customers | 5,163 |
| Customer Churn Rate | 26.58% |
| Customer Retention Rate | 73.42% |

### Churn Rate by Contract Type

| Contract Type | Churn Rate |
|---|---:|
| Month-to-month | 42.71% |
| One year | 11.28% |
| Two year | 2.85% |

Month-to-month customers recorded the highest churn rate and contributed an estimated monthly revenue loss of 120,847.10 from 1,655 churned customers.

### Customer Behaviour Analysis

| Parameter | Churned Customers | Retained Customers |
|---|---:|---:|
| Average Monthly Charges | 74.44 | 61.31 |
| Average Tenure (Months) | 17.98 | 37.65 |

- Churned customers had higher average monthly charges and shorter average tenure.
- Electronic check users recorded a churn rate of 45.29%, exceeding the overall churn rate of 26.58%.

### Network Performance Analysis

| Network Area | Average Download Speed | Total Downtime |
|---|---:|---:|
| Pune | 95 Mbps | 15 minutes |
| Mumbai | 62.50 Mbps | 110 minutes |
| Nagpur | 50 Mbps | 100 minutes |

- Pune recorded the highest average download speed in the simulated dataset.
- Mumbai recorded the highest total downtime.
- Fiber optic customers recorded higher average download and upload speeds than DSL customers in the simulated dataset.
- Among two customers experiencing poor network quality, one churned and one was retained.

These network findings are illustrative and require validation using a larger, actual network performance dataset.

## 10. Business Recommendations

- Encourage customers to switch from month-to-month contracts to long-term contracts through discounts and benefits.
- Introduce targeted retention offers for customers with shorter tenure and higher monthly charges.
- Review subscription pricing and provide competitive service plans.
- Investigate the higher churn rate among electronic check users.
- Collect actual network performance data to identify areas requiring service improvements.
- Maintain comprehensive network performance records for internet customers.
- Regularly monitor customer churn, retention rates and estimated revenue loss.

## 11. Repository Structure

| Folder / File | Description |
|---|---|
| [Dataset](./Dataset/) | Telecom customer churn dataset |
| [SQL](./SQL/) | Database setup, DDL, DML and business analysis scripts |
| [Documentation](./Documentation/) | Complete case study report in PDF format |
| [Screenshots](./Screenshots/) | Database schema and SQL output screenshots |
| README.md | Project overview and documentation |

## 12. How to Run the Project

1. Download or clone this repository.
2. Install MySQL Server 8.0 or later and MySQL Workbench.
3. Create the `telecommunication` database.
4. Import the customer CSV dataset into the `customers_raw` table using MySQL Workbench.
5. Execute the remaining database setup statements from the SQL folder to create the cleaned customer table and network performance table, apply constraints and insert records.
6. Execute the business analysis SQL script.
7. Refer to the Documentation and Screenshots folders for expected outputs and detailed explanations.

## 13. Project Documentation

The complete case study report includes:

- Introduction and business problem
- Business objectives and requirements
- Dataset description
- Database schema and table structure
- DDL and DML implementation
- Data validation summary
- 10 practical SQL questions and solutions
- Query output screenshots
- Business recommendations
- Conclusion

[View Complete Project Documentation](./Documentation/)

## 14. Conclusion

This project demonstrates how SQL can be used to transform raw telecom customer data into meaningful business insights.

The analysis identifies customer churn patterns, estimates monthly revenue loss and evaluates customer retention opportunities. The supplementary network analysis demonstrates how customer data can be integrated with network performance measurements.

The project strengthens practical skills in relational database management, SQL querying, data validation and business-oriented data analysis.

## 15. Author

**Rohit Wankar**


- [GitHub Profile](https://github.com/RohitWankar01)
- [LinkedIn Profile](https://www.linkedin.com/in/rohit-wankar-71989a252)

---

If you find this project useful, consider giving the repository a star.

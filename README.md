# Data Warehouse and Analytics Project

## Project Overview

Welcome to my **Data Warehouse and Analytics Project** repository!

This project demonstrates the development of a modern SQL Server Data Warehouse using **Medallion Architecture (Bronze, Silver, and Gold layers)**. It focuses on integrating data from CRM and ERP source systems, performing ETL operations, implementing data quality checks, and developing analytical data models for business reporting.

The main objective is to transform raw business data into clean, structured, and business-ready information that supports data analysis and informed decision-making.

## Project Objectives

- Design and develop a modern Data Warehouse using SQL Server.
- Extract and load data from CRM and ERP source systems.
- Implement ETL pipelines using SQL Server.
- Perform data cleansing, standardization, and transformation.
- Build dimension and fact views using Star Schema modeling.
- Develop SQL-based analytical reports to identify business insights.

## Technologies and Tools

- **Database:** Microsoft SQL Server
- **SQL Development:** SQL Server Management Studio (SSMS)
- **Data Processing:** T-SQL
- **Architecture:** Medallion Architecture
- **Data Modeling:** Star Schema
- **Data Visualization:** Power BI (for future reporting integration)
- **Documentation:** GitHub and Draw.io

## Data Architecture



### 1. Bronze Layer – Raw Data

The Bronze layer stores raw data directly from the CRM and ERP source systems.

**Key Activities:**
- Import CSV files into SQL Server.
- Load raw data without applying transformations.
- Maintain source-level data as received.
- Implement full-load and truncate-and-insert operations.

**Object Type:** Tables

### 2. Silver Layer – Cleaned and Transformed Data

The Silver layer focuses on improving data quality and preparing data for analytical processing.

**Key Activities:**
- Remove duplicate records.
- Handle NULL and unwanted values.
- Standardize data formats.
- Correct inconsistent data.
- Validate and transform source data.
- Integrate CRM and ERP datasets.

**Object Type:** Tables

### 3. Gold Layer – Business-Ready Data

The Gold layer contains business-ready data designed for reporting and analytical queries.

**Key Activities:**
- Create customer and product dimension views.
- Develop sales fact views.
- Integrate data from multiple Silver layer tables.
- Implement surrogate keys using ROW_NUMBER().
- Establish relationships between fact and dimension views.
- Implement Star Schema data modeling.

**Object Type:** Views

## Data Modeling – Star Schema

The Gold layer follows Star Schema modeling, consisting of dimension and fact views.

### Dimension Views

**1. gold.dim_customers**

Contains customer-related information:
- Customer ID
- Customer Number
- First Name
- Last Name
- Country
- Marital Status
- Gender
- Birthdate
- Customer Creation Date

**2. gold.dim_products**

Contains product-related information:
- Product ID
- Product Number
- Product Name
- Category
- Subcategory
- Product Cost
- Product Line
- Start Date

### Fact View

**gold.fact_sales**

Contains sales transaction information:
- Order Number
- Product Key
- Customer Key
- Order Date
- Shipping Date
- Due Date
- Sales Amount
- Quantity
- Price

### Star Schema Relationships

- Customer Dimension → Sales Fact
- Product Dimension → Sales Fact

The fact view connects customer and product dimensions through their respective keys, enabling analytical queries across sales transactions.

## Project Repository Structure

```text
data-warehouse-project/
│
├── datasets/
│   └── CRM and ERP source CSV files
│
├── docs/
│   ├── etl.drawio
│   ├── data_architecture.drawio
│   ├── data_catalog.md
│   ├── data_flow.drawio
│   ├── data_models.drawio
│   └── naming-conventions.md
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   └── gold/
│
├── tests/
│
├── README.md
├── LICENSE
└── requirements.txt
```

## Business Analytics

The data warehouse is designed to support business analysis in the following areas:

- **Customer Analysis:** Understand customer behavior and customer distribution.
- **Product Analysis:** Evaluate product performance, categories, and sales contributions.
- **Sales Analysis:** Analyze sales transactions, revenue, quantities, and sales trends.

## Key Learning Outcomes

Through this project, I am developing practical knowledge and hands-on experience in:

- SQL Server and T-SQL development.
- ETL pipeline development.
- Bronze, Silver, and Gold layer implementation.
- Data cleansing and transformation.
- SQL Joins and Window Functions.
- Stored Procedures and Views.
- Fact and Dimension modeling.
- Primary Keys, Foreign Keys, and Surrogate Keys.
- Star Schema and Data Warehouse concepts.
- Data integration from CRM and ERP systems.

## Project Status

**Development in Progress**

The Bronze and Silver layers have been implemented, and the Gold layer is being developed with customer and product dimensions and a sales fact view.

## About Me

I am interested in Data Engineering and SQL development, with a focus on building practical data warehouse solutions.

This project is part of my hands-on learning journey in SQL Server, ETL development, data transformation, and data modeling.

**GitHub:** [Add your GitHub Profile URL]

**LinkedIn:** [Naveen Karnekanti](https://www.linkedin.com/in/naveen-karnekanti-527593174/)

## License

This project is licensed under the MIT License. Please refer to the LICENSE file for additional information.

# Data Warehouse and Analytics Project

Welcome to the **Data Warehouse and Analytics Project** repository! 🚀
This project demonstrates a comprehensive data warehousing and analytics solution, from building a data warehouse to generating actionable insights. Designed as a portfolio project, it highlights industry best practices in data engineering and analytics.

---

## 📋 Project Overview

This project involves:

1. **Data Architecture:** Designing a Modern Data Warehouse Using Medallion Architecture **Bronze**, **Silver**, and **Gold** layers.
2. **ETL Pipelines:** Extracting, transforming, and loading data from source systems into the warehouse.
3. **Data Modeling:** Developing fact and dimension tables optimized for analytical queries.
4. **Analytics & Reporting:** Creating SQL-based reports and dashboards for actionable insights.

🎯 This repository is an excellent resource for professionals and students looking to showcase expertise in:

* SQL Development
* Data Architect
* Data Engineering
* ETL Pipeline Developer
* Data Modeling
* Data Analytics
* Data Modeling
* Data Analytics

🛠️ Important Links & Tools:

Everything is for Free!

* Datasets: Access to the project dataset (csv files).
* SQL Server Express: Lightweight server for hosting your SQL database.
* SQL Server Management Studio (SSMS): GUI for managing and interacting with databases.
* Git Repository: Set up a GitHub account and repository to manage, version, and collaborate on your code efficiently.
* DrawIO: Design data architecture, models, flows, and diagrams.
* Notion: All-in-one tool for project management and organization.
* Notion Project Steps: Access to All Project Phases and Tasks.

🚀 Project Requirements

Building the Data Warehouse (Data Engineering)

Objective
Develop a modern data warehouse using SQL Server to consolidate sales data, enabling analytical reporting and informed decision-making.

Specifications
* Data Sources: Import data from two source systems (ERP and CRM) provided as CSV files.
* Data Quality: Cleanse and resolve data quality issues prior to analysis.
* Integration: Combine both sources into a single, user-friendly data model designed for analytical queries.
* Scope: Focus on the latest dataset only; historization of data is not required.
* Documentation: Provide clear documentation of the data model to support both business stakeholders and analytics teams.

BI: Analytics & Reporting (Data Analytics)

Objective

Develop SQL-based analytics to deliver detailed insights into:

* Customer Behavior
* Product Performance
* Sales Trends

These insights empower stakeholders with key business metrics, enabling strategic decision-making.

For more details, refer to docs/requirements.md.

Data Architecture

The data architecture for this project follows Medallion Architecture Bronze, Silver, and Gold layers:
## 🏗️ Data Architecture

The data architecture for this project follows Medallion Architecture **Bronze**, **Silver**, and **Gold** layers:

![Data Architecture](https://github.com/naveen1695/sql-data-warehouse-project/blob/main/docs/Data-Architecture.pdf)

1. **Bronze Layer**: Stores raw data as-is from the source systems. Data is ingested from CSV Files into SQL Server Database.
2. **Silver Layer**: This layer includes data cleansing, standardization, and normalization processes to prepare data for analysis.
3. **Gold Layer**: Houses business-ready data modeled into a star schema required for reporting and analytics.

Database.
2. Silver Layer: This layer includes data cleansing, standardization, and normalization processes to prepare data for analysis.
3. Gold Layer: Houses business-ready data modeled into a star schema required for reporting and analytics.

## 📂 Repository Structure

```text
data-warehouse-project/
├── datasets/                           # Raw datasets used for the project (ERP and CRM data)
├── docs/                               # Project documentation and architecture details
│   ├── etl.drawio                      # Draw.io file shows all different techniques and methods of ETL
│   ├── data_architecture.drawio        # Draw.io file shows the project's architecture
│   ├── data_catalog.md                 # Catalog of datasets, including field descriptions and metadata
│   ├── data_flow.drawio                # Draw.io file for the data flow diagram
│   ├── data_models.drawio              # Draw.io file for data models (star schema)
│   └── naming-conventions.md           # Consistent naming guidelines for tables, columns, and files
├── scripts/                            # SQL scripts for ETL and transformations
│   ├── bronze/                         # Scripts for extracting and loading raw data
│   ├── silver/                         # Scripts for cleaning and transforming data
│   └── gold/                           # Scripts for creating analytical models
├── tests/                              # Test scripts and quality files
├── README.md                           # Project overview and instructions
├── LICENSE                             # License information for the repository
├── .gitignore                          # Files and directories to be ignored by Git
└── requirements.txt                    # Dependencies and requirements for the project
```



## 🛡️ License

This project is licensed under the [MIT License](LICENSE). You are free to use, modify, and share this project with proper attribution.

---
Here is a professional and detailed **About Me** section for your GitHub README. I've written it around your SQL Server Data Warehouse project and your Azure Data Engineering career goal, without claiming tools or experience you haven't established.

## 🌟 About Me

Hi there! I'm **Naveen Karnekanti**, an aspiring Data Engineer passionate about SQL Development, Data Engineering, and Data Warehousing.

I have **3 years of professional experience** as a Senior Analyst at Virtusa, where I have developed skills in data analysis, data accuracy, quality management, and delivering business-focused insights.

Currently, I am focusing on building my technical expertise in **Azure Data Engineering and SQL Server** through hands-on projects, practical exercises, and continuous learning.

### 💻 Technical Skills & Learning

- **SQL:** Advanced SQL, Joins, CTEs, Subqueries, Window Functions, and Stored Procedures.
- **Database:** Microsoft SQL Server and SSMS.
- **Data Warehousing:** ETL Pipelines, Data Integration, Data Cleansing, and Data Transformation.
- **Data Modeling:** Fact Tables, Dimension Tables, and Star Schema.
- **Data Architecture:** Bronze, Silver, and Gold Layers (Medallion Architecture).
- **Programming:** Python (Intermediate).
- **Data Analysis:** Advanced Excel and PowerPoint.
- **Cloud Technologies:** Learning Azure Data Engineering, Azure Data Factory, Azure Databricks, and PySpark.

### 🚀 Current Focus

- Building practical SQL Server Data Warehouse projects.
- Developing ETL pipelines using SQL.
- Understanding real-world data engineering scenarios.
- Improving SQL query optimization and problem-solving skills.
- Learning Azure Data Engineering concepts and tools.
- Developing end-to-end data engineering projects.

### 🎯 Career Objective

My goal is to grow as a Data Engineer by combining my professional experience in data analysis and quality management with technical expertise in SQL, ETL development, Data Warehousing, and Azure Cloud technologies.

### 🤝 Let's Connect!

I'm always interested in connecting with Data Engineers, SQL Developers, technology enthusiasts, and professionals who share an interest in data and analytics.

- **LinkedIn:** [Connect with me](https://www.linkedin.com/in/naveen-karnekanti-527593174/)
- **GitHub:** [Explore my projects](https://github.com/)

Thanks for visiting my GitHub profile! Feel free to explore my repositories and follow my learning journey in Data Engineering.

⭐ If you find my projects useful, don't forget to give them a star!

**My suggestion:** Use this section at the bottom of your README under `## About Me`. It presents your actual professional background while showing recruiters your transition towards Azure Data Engineering.

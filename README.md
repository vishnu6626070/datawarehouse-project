# SQL Data Warehouse and Analytics Project

![SQL Server](https://img.shields.io/badge/SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/T--SQL-0078D4?style=for-the-badge)
![Data Engineering](https://img.shields.io/badge/Domain-Data%20Engineering-orange?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-In%20Progress-yellow?style=for-the-badge)

## 📌 Project Overview

This project focuses on designing and building a **SQL-based Data Warehouse** using data from CRM (Customer Relationship Management) and ERP (Enterprise Resource Planning) systems.

The objective is to develop an end-to-end data warehouse solution that consolidates raw data from multiple source systems, cleans and transforms it, and organizes it into an analytical data model for reporting and business intelligence.

The project follows the **Medallion Architecture (Bronze, Silver, and Gold)** to maintain a structured and scalable data processing workflow.

This is a hands-on Data Engineering learning project based on the Data with Baraa SQL Data Warehouse tutorial.

## 🎯 Project Objectives

- Design and implement a modern SQL Data Warehouse.
- Integrate data from multiple CRM and ERP source systems.
- Build ETL pipelines using SQL Server and T-SQL.
- Implement Bronze, Silver, and Gold data layers.
- Perform data cleaning, transformation, and validation.
- Develop fact and dimension tables.
- Implement a Star Schema for analytical queries.
- Generate business insights using SQL.

## 🏗️ Data Warehouse Architecture

The project follows a three-layer Medallion Architecture.

### Overall Architecture

```text
       SOURCE SYSTEMS
       ┌─────────────┐
       │     CRM     │
       └──────┬──────┘
              │
       ┌──────▼──────┐
       │     ERP     │
       └──────┬──────┘
              │
              ▼
     ┌──────────────────┐
     │   BRONZE LAYER   │
     │   Raw Data Load  │
     └────────┬─────────┘
              │
              ▼
     ┌──────────────────┐
     │   SILVER LAYER   │
     │ Clean & Transform│
     └────────┬─────────┘
              │
              ▼
     ┌──────────────────┐
     │    GOLD LAYER    │
     │ Business Models  │
     └────────┬─────────┘
              │
              ▼
     ┌──────────────────┐
     │    ANALYTICS     │
     │ Business Insights│
     └──────────────────┘
```

### 1. Bronze Layer – Raw Data

- Ingest raw data from CRM and ERP CSV files.
- Store source data without major transformations.
- Maintain the original structure of incoming datasets.
- Support traceability of source data.

### 2. Silver Layer – Cleaned Data

- Perform data cleansing and standardization.
- Handle missing and duplicate records.
- Transform data types and formats.
- Resolve inconsistencies between source systems.
- Prepare reliable data for analytical modeling.

### 3. Gold Layer – Business-Ready Data

- Create fact and dimension tables.
- Implement Star Schema modeling.
- Establish relationships between analytical tables.
- Prepare business-ready datasets for reporting and analysis.

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| SQL Server | Data Warehouse Database |
| SQL Server Management Studio (SSMS) | Database Management |
| T-SQL | ETL and Data Transformation |
| Draw.io | Architecture and Data Modeling |
| CSV | Source Data |
| Git & GitHub | Version Control and Documentation |

## 📂 Project Structure

```text
SQL-Data-Warehouse/
│
├── datasets/
│   ├── source_crm/
│   └── source_erp/
│
├── scripts/
│   ├── bronze/
│   ├── silver/
│   ├── gold/
│   └── init_database.sql
│
├── docs/
│   ├── architecture/
│   ├── data_models/
│   └── project_documentation.md
│
├── tests/
│   └── quality_checks.sql
│
└── README.md
```

*This is the suggested repository organization; update folder names to match the actual implementation.*

## 🔄 ETL Workflow

The project follows these major data engineering steps:

1. **Extract:** Collect source data from CRM and ERP CSV files.
2. **Load:** Load raw data into the Bronze layer.
3. **Transform:** Clean, standardize, and validate data in the Silver layer.
4. **Model:** Build fact and dimension tables in the Gold layer.
5. **Analyze:** Execute SQL queries to extract meaningful business insights.

## 📊 Data Modeling

The Gold layer uses a Star Schema approach consisting of:

- **Fact Tables:** Store measurable business events and metrics.
- **Dimension Tables:** Store descriptive attributes used for analytical filtering and grouping.

The data model is designed to support efficient analytical queries and business reporting.

## 🔍 Data Quality Checks

Data quality is an important part of this project.

The planned validation checks include:

- Duplicate record detection.
- NULL value identification.
- Primary key validation.
- Data type consistency.
- Referential integrity.
- Data consistency across source systems.

## 📈 Expected Outcomes

By completing this project, the expected outcomes include:

- A functional SQL-based Data Warehouse.
- Integration of CRM and ERP datasets.
- Implementation of the Bronze, Silver, and Gold architecture.
- Reusable SQL-based ETL scripts.
- A dimensional data model using Star Schema.
- Data quality validation procedures.
- Analytical SQL queries for business insights.

## 📚 Learning Outcomes

Through this project, I aim to strengthen my understanding of:

- Data Warehouse Architecture
- ETL Pipeline Development
- Advanced SQL and T-SQL
- Data Cleaning and Transformation
- Dimensional Data Modeling
- Fact and Dimension Tables
- Star Schema
- Data Quality and Validation
- Git and GitHub

## 🚀 Future Enhancements

After completing the core SQL Data Warehouse, I plan to explore additional Data Engineering capabilities:

- Automate data ingestion using Python.
- Implement incremental data loading.
- Add logging and error handling.
- Integrate Power BI for data visualization.
- Explore cloud-based data warehousing using AWS.
- Improve pipeline automation and monitoring.

## 📖 Learning Reference

**Tutorial:** Data Warehouse and Analytics Project

**Creator:** Data with Baraa

**YouTube:** https://www.youtube.com/@DataWithBaraa

This project is being developed as a practical learning experience to build strong foundations in Data Engineering and SQL-based Data Warehousing.

---

**Author:** Vishnu Vardhan Reddy

**Field:** Computer Science and Data Science

**Career Focus:** Data Engineering

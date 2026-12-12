# 🎬 Movie Rental Data Warehouse

![MySQL](https://img.shields.io/badge/MySQL-Database-4479A1?logo=mysql&logoColor=white)
![Python](https://img.shields.io/badge/Python-Programming-3776AB?logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-ETL-150458?logo=pandas&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Analytics-blue)
![Matplotlib](https://img.shields.io/badge/Matplotlib-Visualization-green)
![Status](https://img.shields.io/badge/Project-Completed-success)

## 📌 Project Overview

This academic project focuses on designing and implementing a Movie Rental Data Warehouse using the Sakila OLTP database.

The main objective is to transform operational movie rental data into a dimensional model that supports analytical reporting, business intelligence, and data-driven decision-making.

The project includes database design, dimensional modeling, Extract-Transform-Load (ETL), analytical queries, data visualization, and data quality validation.

## 👥 Project Team

| Student Name |
|---|
| Waseem Ahmad |
| Asem Ahmad |

**Instructor:** Dr. Momen Abu Ghazaleh

**Course:** Data Warehousing / Data Architecture

----

## 📑 Table of Contents

- Project Objectives
- Technologies and Tools
- Business Questions
- Data Warehouse Architecture
- Dimensional Model
- ETL Process
- Data Warehouse Results
- Data Visualization
- Data Quality
- Project Structure
- Execution Instructions
- Conclusion

---

## 🎯 Project Objectives

- Understand the differences between OLTP and OLAP systems.
- Design a dimensional data warehouse based on an operational database.
- Identify relevant business questions and analytical requirements.
- Implement three fact tables and five dimension tables.
- Apply ETL using Python and Pandas.
- Analyze movie popularity, revenue, and staff activity.
- Create meaningful visualizations.
- Validate data quality and consistency.

---

## 🛠️ Technologies and Tools

| Technology | Purpose |
|---|---|
| MySQL Server | Database storage and management |
| MySQL Workbench | Database design, SQL execution, and EER modeling |
| SQL | Data extraction, analysis, and validation |
| Python | ETL implementation |
| Pandas | Data cleaning, transformation, aggregation, and loading |
| SQLAlchemy | Python and MySQL connectivity |
| PyMySQL | MySQL database driver |
| Matplotlib | Data visualization |
| Visual Studio Code | Development environment |
| Jupyter Notebook | Interactive ETL and analytical workflow |
| GitHub | Project documentation and version control |

---

## ❓ Business Questions

Three analytical questions were selected from the assignment requirements.

| ID | Business Question | Fact Table |
|---|---|---|
| Q1 | Which films are rented most frequently? | fact_rental |
| Q2 | Which films generate the highest revenue? | fact_payment |
| Q10 | Which staff members process the highest number of rentals or payments? | fact_staff_performance |

### Q1 — Film Popularity

Identifies the most frequently rented films to support inventory planning and understand customer preferences.

### Q2 — Film Revenue

Identifies films generating the highest revenue to support financial analysis and business decisions.

### Q10 — Staff Performance

Compares staff transaction volumes to help management understand workload distribution and operational activity.

---

## 🏗️ Data Warehouse Architecture

The project follows an ETL-based architecture.

```mermaid
flowchart TD
    A[Sakila OLTP Database] --> B[Extract]
    B --> C[Transform using Pandas]
    C --> D[Load using SQLAlchemy]
    D --> E[Movie Rental Data Warehouse]
    E --> F[Analytical SQL Queries]
    F --> G[Data Visualization]
    E --> H[Data Quality Validation]
```

The Sakila database serves as the operational data source, while the movie_rental_dw database serves as the analytical data warehouse.

---

## 🗄️ Dimensional Model

The warehouse uses a Fact Constellation (Galaxy) Schema with three fact tables and five shared dimension tables.

### Dimensional Model Diagram

![Dimensional Model](dimensional_model.png)

*Figure 1: Movie Rental Data Warehouse dimensional model.*

### Fact Tables

| Fact Table | Grain | Main Measures | Records |
|---|---|---|---:|
| fact_rental | One row per rental transaction | Rental count, rental duration, late return flag | 16,044 |
| fact_payment | One row per payment transaction | Payment amount, payment count | 16,044 |
| fact_staff_performance | One row per staff member, store, and activity date | Rental count, payment count, total revenue | 164 |

The rental and payment tables store transaction-level data, while the staff performance table stores aggregated daily activity.

### Dimension Tables

| Dimension | Purpose | Records |
|---|---|---:|
| dim_customer | Customer information and location | 599 |
| dim_film | Film characteristics and rental information | 1,000 |
| dim_date | Date-based analysis | 90 |
| dim_store | Store details and geographical information | 2 |
| dim_staff | Staff member information | 2 |

### Design Characteristics

- Surrogate primary keys.
- Foreign key relationships.
- Shared and conformed dimensions.
- Role-playing date dimension.
- Transaction-level fact tables.
- Aggregated staff performance fact table.
- Unique business identifiers and grain constraints.

The physical implementation contains 15 foreign key relationships, including a direct relationship between payment and rental facts.

---

## 🔄 ETL Process

The ETL process was implemented using Python, Pandas, SQLAlchemy, and PyMySQL in a Jupyter Notebook.

### 1. Extract

Relevant data was extracted from the Sakila OLTP database.

| Source Tables | Purpose |
|---|---|
| rental | Rental transactions |
| payment | Payment transactions and revenue |
| inventory | Film and store associations |
| customer | Customer information |
| film | Film information |
| language | Film language |
| store | Store information |
| staff | Employee information |
| address | Address information |
| city | City information |
| country | Country information |

### 2. Transform

The transformation phase includes:

- Joining related operational tables.
- Combining first and last names.
- Removing duplicate dimension identifiers.
- Creating date keys in YYYYMMDD format.
- Mapping operational IDs to warehouse surrogate keys.
- Calculating rental durations.
- Detecting late returns.
- Handling missing return dates.
- Aggregating daily staff rental and payment activity.
- Preparing data types for database loading.

### 3. Load

Dimension tables are loaded before fact tables to maintain referential integrity.

```mermaid
flowchart TD
    A[Load Dimension Tables] --> B[Load Fact Rental]
    B --> C[Load Fact Payment]
    C --> D[Load Fact Staff Performance]
    D --> E[Verify Loaded Data]
```

Pandas to_sql() is used to insert transformed data into the MySQL warehouse.

The notebook implements an initial-load approach with checks that skip loading when destination tables already contain data. Incremental updates and historical change tracking are possible future improvements.

---

## 📊 Data Warehouse Results

| Metric | Result |
|---|---:|
| Dimension Tables | 5 |
| Fact Tables | 3 |
| Total Warehouse Tables | 8 |
| Foreign Key Relationships | 15 |
| Customers | 599 |
| Films | 1,000 |
| Rental Transactions | 16,044 |
| Payment Transactions | 16,044 |
| Staff Performance Records | 164 |
| Total Revenue | $67,406.56 |

---

## 📈 Data Visualization

Three visualizations were created using Matplotlib to answer the selected business questions.

### Figure 2 — Top 10 Most Rented Films

![Top 10 Most Rented Films](top_10_rented_films.png)

**Fact Table:** fact_rental

**Measure:** SUM(rental_count)

#### Key Findings

| Film | Total Rentals |
|---|---:|
| BUCKET BROTHERHOOD | 34 |
| ROCKETEER MOTHER | 33 |
| FORWARD TEMPLE | 32 |
| GRIT CLOCKWORK | 32 |
| JUGGLER HARDLY | 32 |

BUCKET BROTHERHOOD is the most frequently rented film, with 34 rental transactions.

This analysis helps management identify popular films and improve inventory planning.

---

### Figure 3 — Top 10 Films by Revenue

![Top 10 Films by Revenue](top_10_films_by_revenue.png)

**Fact Table:** fact_payment

**Measure:** SUM(payment_amount)

#### Key Findings

| Rank | Film |
|---:|---|
| 1 | TELEGRAPH VOYAGE |
| 2 | WIFE TURN |
| 3 | ZORRO ARK |

TELEGRAPH VOYAGE generated the highest film-associated revenue.

The results demonstrate that the most frequently rented film is not necessarily the film generating the highest revenue.

Payments without an associated film are excluded from this specific film-level analysis.

---

### Figure 4 — Staff Performance

![Staff Performance](staff_performance.png)

**Fact Table:** fact_staff_performance

**Measures:** SUM(rental_count), SUM(payment_count)

#### Key Findings

| Staff Member | Rentals | Payments |
|---|---:|---:|
| Mike Hillyer | 8,040 | 8,054 |
| Jon Stephens | 8,004 | 7,990 |
| **Total** | **16,044** | **16,044** |

Mike Hillyer processed the highest number of rental and payment transactions.

However, the overall transaction volumes of both staff members are relatively similar.

This analysis measures transaction activity and workload rather than overall employee performance quality.

---

## ✅ Data Quality

Five groups of data quality checks were performed using SQL.

| Quality Check | Result |
|---|---|
| Completeness — Record Counts | Passed |
| Uniqueness — Duplicate Records | Passed |
| Referential Integrity | Passed |
| Consistency | Passed |
| Accuracy and Validity | Passed |

### Data Consistency Validation

| Measure | Source Database | Data Warehouse | Aggregated Fact |
|---|---:|---:|---:|
| Rental Count | 16,044 | 16,044 | 16,044 |
| Payment Count | 16,044 | 16,044 | 16,044 |
| Total Revenue | 67,406.56 | 67,406.56 | 67,406.56 |

### Validation Results

- Zero duplicate records under the tested business identifiers.
- Zero orphan records across the three fact tables.
- Zero negative rental durations.
- Zero invalid return dates under the tested rule.
- Zero negative payment amounts.
- Zero payment amount mismatches against the source.
- Matching transaction counts and revenue totals.

All implemented data quality checks passed successfully.

---

## 📂 Project Structure

```text
Movie_Rental_DW/
│
├── README.md
├── create_tables.sql
├── data_verification.sql
├── data_quality.sql
├── etl.ipynb
├── Movie_Rental_DW_Model.mwb
├── Movie_Rental_DW_Report_Final.docx
├── movie_rental_dw_backup.sql
│
├── dimensional_model.png
├── top_10_rented_films.png
├── top_10_films_by_revenue.png
└── staff_performance.png
```

| File | Description |
|---|---|
| create_tables.sql | Warehouse tables and relationships |
| data_verification.sql | Warehouse and foreign key verification |
| data_quality.sql | Data quality validation queries |
| etl.ipynb | ETL implementation and visualization |
| Movie_Rental_DW_Model.mwb | Editable MySQL Workbench model |
| dimensional_model.png | Dimensional model diagram |
| Movie_Rental_DW_Report_Final.docx | Complete academic report |
| movie_rental_dw_backup.sql | Local database backup |
| PNG files | Analytical visualizations |

---

## 🚀 How to Run the Project

### Prerequisites

- MySQL Server
- MySQL Workbench
- Python
- Visual Studio Code or Jupyter Notebook
- Required Python libraries

### Install Dependencies

```bash
pip install pandas sqlalchemy pymysql matplotlib notebook
```

### Execution Steps

1. Import the provided Sakila source database into MySQL.
2. Execute create_tables.sql against a new warehouse database.
3. Open etl.ipynb.
4. Enter the local MySQL password when prompted.
5. Execute the ETL notebook cells in order.
6. Verify that all eight warehouse tables contain data.
7. Execute data_verification.sql.
8. Execute data_quality.sql.
9. Run the visualization cells.

The notebook uses local database connections. Database credentials must not be committed to GitHub.

The database backup and report may be kept private when they contain personal information or restricted data.

---

## 🔮 Future Improvements

- Incremental ETL and automated data refresh.
- Slowly Changing Dimensions (SCD).
- Continuous calendar date dimension.
- Automated data quality monitoring.
- Additional business intelligence dashboards.
- More advanced film category and customer behavior analysis.

---

## 📝 Conclusion

This project demonstrates how operational movie rental data can be transformed into a structured analytical data warehouse.

The implementation integrates dimensional modeling, ETL, analytical SQL queries, data visualization, and data quality validation.

The warehouse successfully supports the three selected business questions and provides meaningful insights into film popularity, revenue generation, and staff transaction activity.

---

**Developed by Waseem Ahmad & Asem Ahmad**

**Supervised by Dr. Momen Abu Ghazaleh**

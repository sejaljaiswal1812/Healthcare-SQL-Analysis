# Healthcare Analytics Project

# 🏥 Healthcare Data Analysis using MySQL

## 📌 Project Description

This project focuses on analysing healthcare data using **MySQL** to understand patient appointments, doctor performance, medical diagnoses, and billing information.

The project uses a relational database containing patient, doctor, appointment, diagnosis, and billing records. SQL queries are used to analyse healthcare operations, identify trends, evaluate doctor performance, and generate meaningful business insights.

The dataset covers the period from January 2025 to October 2026, with currency represented in INR.

---

## 🚀 Features

- Created a relational healthcare database using MySQL.
- Designed and managed five interconnected tables.
- Analysed patient and doctor information.
- Evaluated doctor performance based on completed appointments.
- Analysed appointment completion, cancellation, and no-show rates.
- Identified patients with higher billing amounts.
- Analysed revenue and payment status.
- Examined diagnosis patterns and severity levels.
- Calculated bill collection rates by specialization.
- Used SQL queries to generate meaningful healthcare insights.

---

## 🛠️ Tech Stack

- MySQL
- SQL
- MySQL Workbench

**SQL Concepts Used:**
- SELECT, WHERE, ORDER BY, GROUP BY
- INNER JOIN and LEFT JOIN
- Aggregate Functions (COUNT, SUM, AVG, MAX)
- Subqueries
- Common Table Expressions (CTE)
- Window Functions (RANK, LAG)
- CASE Statements
- Date Functions
- Conditional Aggregation

---

## 📂 Database Structure

The project contains five tables:

```text
Healthcare_Analytics/
│
├── patients
│
├── doctors
│
├── appointments
│
├── diagnoses
│
└── billing
```

### Table Description

| Table | Description |
|---|---|
| patients | Stores patient details |
| doctors | Stores doctor details and specializations |
| appointments | Stores appointment records and status |
| diagnoses | Stores diagnosis names and severity |
| billing | Stores bill amounts and payment status |

---

## ⚙️ How It Works

1. Created the Healthcare_Analytics database.
2. Designed five relational tables with primary and foreign keys.
3. Inserted sample healthcare data into the tables.
4. Verified database tables and records.
5. Used SQL JOINs to combine information from multiple tables.
6. Analysed doctor performance and completed appointments.
7. Calculated appointment completion, cancellation, and no-show percentages.
8. Used subqueries to identify patients with above-average billing amounts.
9. Applied CTEs and window functions to analyse monthly revenue growth and rank doctors.
10. Analysed diagnosis severity and billing collection performance.
11. Generated healthcare insights using SQL queries.

---

## 📊 Key Analysis & KPIs

The project generated the following key metrics:

| KPI | Result |
|---|---:|
| Total Patients | 60 |
| Total Doctors | 20 |
| Total Appointments | 191 |
| Paid Revenue | ₹3,02,050 |
| Bill Collection Rate | 74.46% |
| Appointment Completion Rate | 77.49% |
| No-Show Rate | 9.95% |

### Key Analysis Performed

- Identified the top 10 doctors based on completed appointments.
- Calculated paid revenue and average bill amounts for each specialization.
- Identified patients with a no-show percentage above 25%.
- Found patients whose total billed amount was higher than the average.
- Compared appointment completion, cancellation, and no-show percentages across specializations.
- Analysed monthly revenue growth using CTEs and the LAG() function.
- Ranked doctors using RANK() and PARTITION BY.
- Analysed common diagnoses and severe-case percentages.
- Calculated bill collection rates for different specializations.

---

## ▶️ How to Run Locally

1. Clone the repository:

```bash
git clone https://github.com/your-username/your-repository-name.git
```

2. Navigate to the project folder:

```bash
cd Healthcare-SQL-Analysis
```

3. Open MySQL Workbench.

4. Connect to your MySQL server.

5. Open the SQL project file:

```text
healthcare_analytics_Project.sql
```

6. Execute the SQL script to create the database, tables, insert sample data, and run the analysis queries.

**Note:** The script contains `DROP DATABASE IF EXISTS Healthcare_Analytics;`. Running it will delete an existing database with that name before recreating it. Back up any important data first.

---

## 💡 Future Improvements

- Create an interactive healthcare dashboard using Power BI.
- Connect the MySQL database with Python for further analysis.
- Automate healthcare reporting.
- Perform more detailed analysis of patient and appointment trends.
- Develop visual reports for doctor performance and revenue.

---

## 👩‍💻 Author

**Sejal Jaiswal**

---

## ⭐ Note

This project was created for learning purposes as part of my Data Science and Data Analytics learning journey. It demonstrates practical knowledge of SQL, relational database management, data analysis, and business insights using MySQL.

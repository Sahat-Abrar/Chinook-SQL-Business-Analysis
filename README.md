# Chinook Music Store – SQL Business Analysis

## Project Overview
This project focuses on analyzing the sales data of the Chinook Digital Music Store using Microsoft SQL Server. The objective is to explore the database, examine sales performance, understand customer purchasing patterns, and extract meaningful business insights to support data-driven decisions.
The analysis was performed using SQL queries in SQL Server Management Studio (SSMS).

## Tools Used
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL

## Project Objectives
The analysis addresses several business questions:
1. Explore the database structure and examine the available data.
2. Identify missing values (NULLs) and perform basic data quality checks.
3. Calculate key business metrics, including total customers, invoices, tracks, and invoice line records.
4. Identify popular music genres in the USA to support decisions about selecting new albums.
5. Analyze sales revenue by music genre and artist.
6. Evaluate the sales performance of customer support representatives.
7. Compare sales performance across different countries.
8. Examine monthly and yearly revenue trends.
9. Compare full-album purchases with partial-album purchases to understand customer buying preferences.

## SQL Concepts Applied
The project uses the following SQL concepts:
- SELECT, WHERE, ORDER BY
- Aggregate Functions (COUNT, SUM)
- GROUP BY and HAVING
- INNER JOIN
- Common Table Expressions (CTEs)
- Window Functions
- CASE Statements
- NULL Value Checking
- Dynamic SQL

## Key Findings
- **Customer purchasing patterns:** Partial-album purchases accounted for 96.24% of invoice-and-album purchase combinations, while full-album purchases accounted for 3.76%.
- **Annual revenue:** 2022 recorded the highest annual revenue among the five years analyzed, reaching $481.45.
- **Data quality:** The analysis identified missing values in several columns, including optional customer details, billing information, employee reporting relationships, and track composers.

### Additional Findings
- Most popular genres in the USA: [Add your top results]
- Highest revenue-generating artists: [Add your top results]
- Top-performing countries: [Add your top results]
- Sales performance by support representative: [Add your observations]

## Business Recommendations
- Consider prioritizing music genres with stronger sales performance in the USA when evaluating new album acquisitions.
- Since partial-album purchases dominate the observed invoice-and-album combinations, consider maintaining a strong individual-track purchasing option alongside full albums.
- Monitor country-wise sales performance to identify stronger markets and opportunities for improvement.
- Review monthly and yearly revenue trends to understand changes in sales performance over time.

## Repository Structure
```text
Chinook-SQL-Business-Analysis/
│
├── README.md
│
├── Chinook_Business_Analysis.sql
│
└── Screenshots/
    ├── Database_Exploration.png
    ├── Genre_Analysis.png
    ├── Artist_Revenue.png
    ├── Sales_Analysis.png
    └── Album_Purchase_Analysis.png
```

## Dataset
The project uses the Chinook sample database, which represents a digital music store and contains information about customers, employees, invoices, tracks, albums, artists, and genres.

## Conclusion
This project provided practical experience in using SQL to explore relational databases, analyze business performance, and identify customer purchasing patterns. It demonstrates how SQL can be used to transform raw business data into meaningful insights that support decision-making.

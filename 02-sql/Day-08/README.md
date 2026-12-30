# PayWave – Day 08: Create, Load and Query

## Project Overview

This project focuses on creating the PayWave database, loading the dataset and performing basic SQL queries using MySQL.

## Database Tables

The following five tables were created:

- Merchants
- Campaigns
- Users
- Transactions
- Refunds

## Dataset Row Counts

| Table Name | Total Records |
|---|---:|
| Merchants | 137 |
| Campaigns | 5 |
| Users | 1,815 |
| Transactions | 19,888 |
| Refunds | 376 |
| **Total** | **22,221** |

## SQL Queries

The following SQL concepts were used:

- WHERE – Filtering records
- BETWEEN – Filtering values within a range
- IN – Matching multiple values
- LIKE – Pattern matching
- IS NULL – Identifying missing values
- ORDER BY – Sorting records
- LIMIT – Restricting results
- DISTINCT – Retrieving unique values
- CASE WHEN – Categorising transactions
- Date Functions – Filtering records by month and year

## Design Decisions

1. Used `DECIMAL` for transaction amounts and percentages to avoid floating-point rounding errors.
2. Used Primary Keys and Foreign Keys to maintain relationships and data integrity between tables.

## Tools Used

- MySQL
- MySQL Workbench
- SQL

---

**Day 08 – PayWave SQL Project**

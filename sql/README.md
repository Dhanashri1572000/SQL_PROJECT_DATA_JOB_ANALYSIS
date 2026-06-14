# SQL Project: Data Job Market Analysis

## Project Overview

This project analyzes data job postings to understand job demand, salary trends, required skills, top hiring companies, and remote work opportunities.

The goal of this project is to practice real-world SQL skills using PostgreSQL.

## Tools Used

- PostgreSQL
- VS Code
- SQLTools Extension
- Git
- GitHub

## Database Tables

### companies
Stores company details.

### jobs
Stores job posting details such as job title, location, salary, work mode, and posting date.

### skills
Stores technical skills.

### job_skills
Bridge table connecting jobs and skills.

## SQL Concepts Practiced

- CREATE TABLE
- INSERT INTO
- SELECT
- WHERE
- ORDER BY
- GROUP BY
- HAVING
- JOINS
- CTEs
- Subqueries
- Views
- CASE
- UNION
- Window Functions
- PostgreSQL Functions

## Key Business Questions

1. What are the highest paying data jobs?
2. Which companies are hiring the most?
3. What are the most in-demand skills?
4. Which skills are linked to higher salaries?
5. Are remote jobs paying more than onsite jobs?
6. Which jobs require both SQL and Python?

## Key Insights

- Machine Learning Engineer and Data Engineer roles have the highest salaries.
- SQL is the most common required skill.
- Remote roles are common in data-related jobs.
- Python, SQL, and Machine Learning are linked to higher salaries.
- Technology companies offer higher average salaries compared to retail and finance roles.

## How to Run This Project

1. Install PostgreSQL.
2. Install VS Code.
3. Install SQLTools and SQLTools PostgreSQL Driver.
4. Create a PostgreSQL database named:

```sql
CREATE DATABASE job_market_analysis;
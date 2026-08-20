# Netflix-Global-Content-Case-Study-SQL
Analyzed Netflix’s global content dataset through 16 business questions using SQL. Explored content trends, genres, countries, actors, release patterns, and additions using CTEs, JOINs, window functions, aggregations, string manipulation, and ranking techniques.

<p align="center"><img width="613" height="407" alt="image" src="https://github.com/user-attachments/assets/bdf67270-8c60-4706-b066-c3942e6fb5d4" /> </p>

<p align="center">
  <b>Turning Real-World Business Questions into SQL-Driven Insights</b>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/SQL-SQL%20Server-red?style=for-the-badge&logo=microsoftsqlserver"/>
  <img src="https://img.shields.io/badge/Data%20Analysis-8A2BE2?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Business%20Problems-16-orange?style=for-the-badge"/>
</p>

---

## 📌 Project Overview

This project is a **SQL-based Netflix Case Study** designed to solve a collection of practical business questions using the Netflix titles dataset.

Instead of focusing on isolated SQL functions, this case study demonstrates how **multiple SQL concepts work together to solve real-world analytical problems**.

The questions range from basic content analysis to more advanced problems involving:

* 📊 Aggregation & ranking
* 🔎 Text searching and filtering
* 🧹 Data cleaning & transformation
* 🔀 Splitting multi-value columns
* 🧮 Percentage and average calculations
* 🧩 Common Table Expressions (CTEs)
* 🔗 `CROSS APPLY`
* 📈 Business-oriented comparisons
* 🏷️ Conditional categorization

> 💡 **Real-World SQL Insight:**
> In business analytics, a problem rarely requires only one SQL function. A meaningful business question often requires **multiple functions, transformations, aggregations and logical steps working together** to produce an actionable result. This case study is built to reflect that practical use of SQL.

---

# 🎯 Business Questions Covered

### 01. 🎬 Content Type Analysis

**Count the number of movies vs TV shows.**

Helps understand Netflix's content mix and distribution between movies and television shows.

---

### 02. ⭐ Rating Analysis

**Find the most frequently received rating for movies and TV shows.**

Useful for understanding the dominant content-rating categories across different content types.

---

### 03. 📅 Latest Movie Releases

**List all movies released in the last year.**

Identifies recent movie releases and helps analyze Netflix's latest content offerings.

---

### 04. 📺 Recently Added Shows

**List all TV shows added to Netflix in the last 2 years.**

Provides insight into Netflix's recent investment in television content.

---

### 05. 🌍 Top Countries

**Find the top 5 countries with the most content on Netflix.**

🔎 Uses:

* `STRING_SPLIT()`
* `CROSS APPLY`
* `GROUP BY`
* `COUNT()`
* `TOP`
* `ORDER BY`

This problem demonstrates how to handle **multiple countries stored within a single column** before performing analysis.

---

### 06. ⏱️ Longest Content

**Identify the longest-duration movie or TV show.**

Demonstrates filtering, sorting and comparison of content duration.

---

### 07. 📆 Recent Netflix Additions

**Find all content added to Netflix in the last 5 years.**

Helps identify Netflix's recent content additions based on the date added.

---

### 08. 🎬 Director-Based Analysis

**Find all movies/TV shows by director 'Rajiv'.**

Demonstrates text-based filtering and searching within the director information.

---

### 09. 📺 TV Shows by Seasons

**List all TV shows with more than 5 seasons.**

🔎 Requires:

* `REPLACE()`
* `TRY_CAST()`
* String manipulation
* Numeric conversion
* Filtering

This represents a common real-world scenario where **data stored as text must be cleaned and converted before analysis**.

---

### 10. 🏷️ Genre Analysis

**Count the number of content items in each genre.**

🔎 Uses:

* `STRING_SPLIT()`
* `CROSS APPLY`
* `GROUP BY`
* `COUNT()`

Since multiple genres can exist in the `listed_in` column, the values must first be separated before aggregation.

---

### 11. 🇮🇳 India Content Trend vs Average

**Find the top 5 years with the maximum number of content additions to Netflix in India and compare each year with the overall average.**

The comparison includes:

* 📊 Yearly content count
* 📈 Overall average
* ➕ Numerical difference
* 📉 Percentage difference

🔎 This is one of the more advanced business problems in the case study and uses:

`CTE` → `GROUP BY` → `AVG()` → `CROSS JOIN` → Percentage Calculation → `ROUND()` → `TOP` → `ORDER BY`

> 💡 This demonstrates how multiple SQL operations can be combined to answer a single business question.

---

### 12. 🎞️ Documentary Movies

**List all movies that are documentaries.**

Uses text-based filtering to identify documentary content within Netflix's movie catalogue.

---

### 13. ❓ Missing Director Information

**List all content where director information is missing.**

Useful for identifying incomplete data and demonstrating **NULL handling in SQL**.

---

### 14. 🎭 Khan Actor Analysis

**List all movies where any Khan actor appears in the last 10 years.**

Combines:

* Date filtering
* Text searching
* Multiple conditions
* Content-type filtering

This demonstrates how SQL can combine multiple business conditions within a single query.

---

### 15. 🏆 Top 10 Actors in Indian Movies

**Find the top 10 actors who appeared in the most movies released in India.**

🔎 Uses:

* `STRING_SPLIT()`
* `CROSS APPLY`
* `GROUP BY`
* `COUNT()`
* `TOP`
* `ORDER BY`

The `cast` column contains multiple actors in a single row, requiring transformation before actors can be counted and ranked individually.

---

### 16. 🏷️ Content Categorization

**Categorize Netflix content as `Bad Content` if the description mentions killing or violence, otherwise categorize it as `Good Content`.**

🔎 Uses:

* `CASE`
* Text-based conditions
* Pattern matching
* Aggregation

This demonstrates how SQL can be used to create **business-defined categories from raw text data**.

> ⚠️ The categorization is purely based on the defined text conditions and is intended as a SQL/business-rule demonstration.

---

# 🛠️ SQL Concepts & Skills Demonstrated

### 🔹 Core SQL

* `SELECT`
* `WHERE`
* `GROUP BY`
* `HAVING`
* `ORDER BY`
* `TOP`
* `DISTINCT`

### 🔹 Aggregation

* `COUNT()`
* `AVG()`
* `MAX()`
* `SUM()`
* Aggregation-based comparisons

### 🔹 Data Cleaning & Transformation

* `REPLACE()`
* `TRY_CAST()`
* String manipulation
* NULL handling

### 🔹 Advanced SQL

* Common Table Expressions (`CTEs`)
* `CROSS APPLY`
* `STRING_SPLIT()`
* `CASE`
* Conditional logic
* Percentage calculations
* Ranking and sorting

### 🔹 Date Analysis

* Date filtering
* Recent-year analysis
* Rolling time-period conditions

### 🔹 Text Analysis

* `LIKE`
* Pattern matching
* Searching within descriptions
* Multi-value column handling

---

# 📂 Project Structure

```text
Netflix-SQL-Case-Study/
│
├── 📄 README.md
├── 📄 Netflix_SQL_Case_Study.sql
├── 📊 netflix_titles.csv
│
└── 🖼️ assets/
    └── netflix-logo.png
```


---

# 💼 Business-Oriented SQL Approach

A key objective of this project was to move beyond **"learning SQL functions"** and focus on **solving business problems with SQL**.

For example:

```text
Business Question
       ↓
Understand the Data
       ↓
Clean / Transform Data
       ↓
Apply Business Logic
       ↓
Aggregate & Compare
       ↓
Rank / Filter Results
       ↓
Generate Business Insight
```

A single business problem may therefore require several SQL techniques together.

For example:

```text
India Content Analysis
        ↓
STRING_SPLIT()
        ↓
CROSS APPLY
        ↓
Filtering
        ↓
GROUP BY
        ↓
COUNT()
        ↓
CTE
        ↓
AVG()
        ↓
CROSS JOIN
        ↓
Percentage Calculation
        ↓
ROUND()
        ↓
TOP 5
        ↓
ORDER BY
```

This reflects how SQL is commonly used in **real-world data analysis**, where the objective is not simply to demonstrate a function, but to transform raw data into an answer to a business question.

---

# 📈 Key Learning Outcomes

Through this case study, I strengthened my ability to:

✅ Translate business questions into SQL logic
✅ Work with real-world, imperfect datasets
✅ Handle multi-value columns
✅ Clean and transform textual data
✅ Perform time-based analysis
✅ Compare actual performance against averages
✅ Build conditional business classifications
✅ Combine multiple SQL functions in a single analytical workflow
✅ Use CTEs for multi-step analysis
✅ Approach SQL from a **business analyst's perspective**

---

# 🎯 Project Objective

The ultimate goal of this project was to demonstrate that **SQL is more than a collection of individual functions**.

A strong SQL analyst should be able to:

> **Understand the business problem → determine the required logic → transform the data → apply multiple SQL techniques → produce a meaningful result.**

This Netflix case study is a practical demonstration of that approach.

---

## 🚀 Conclusion

This project helped bridge the gap between **SQL syntax and real-world analytical problem solving**.

With **16 business questions**, the case study covers a wide range of SQL techniques while maintaining a strong focus on how those techniques can be combined to answer practical business questions.

### ⭐ Key Takeaway

**The value of SQL isn't in knowing individual functions — it's in knowing how to combine them to solve business problems.**

---

## 👨‍💻 About the Project

**Project Type:** SQL Case Study
**Domain:** Entertainment / Streaming
**Database:** SQL Server
**Focus:** Data Analysis & Business Problem Solving
**Business Questions:** 16
**Primary Skill:** SQL

---

<p align="center">
  <b>🎬 Turning Data into Decisions with SQL 📊</b>
</p>

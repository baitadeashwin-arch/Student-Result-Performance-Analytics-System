# 🎓 SQL Project: Student Performance Analysis

This project performs in-depth analysis of student exam performance using structured SQL queries in MySQL. It identifies academic patterns, subject strengths, performance bands, and highlights potential scholarship eligibility.

---

## 📁 Files Included

| File Name                        | Description                                                    |
|----------------------------------|----------------------------------------------------------------|
| `student_performance_analysis.sql` | SQL queries for insights and analysis (strongest subject, banding, etc.) |
| `studentdb_studentsperformance.sql` | SQL script to create the database `StudentDB` and table `StudentsPerformance` |
| `StudentsPerformance.csv`         | student dataset ready for import into MySQL            |

---

## 🗄️ Dataset Info

- **Source**: [Kaggle - Students Performance in Exams](https://www.kaggle.com/datasets/spscientist/students-performance-in-exams)
- **Format**: Excel
- **Imported into**: MySQL via Workbench

---

## 🛠️ How to Use

1. Open **MySQL Workbench** or preferred SQL tool  
2. Run `studentdb_studentsperformance.sql` to:
   - Create the database `StudentDB`
   - Create the table `StudentsPerformance`

3. Import `StudentsPerformance.csv` into the `StudentsPerformance` table  
4. Run `student_performance_analysis.sql` to extract insights

---

## 📊 Key Insights & Queries

- ✅ **Strongest Subject per Student**  
- ✅ **Students Who Scored Equally in All Subjects**  
- ✅ **Scholarship Eligibility**: Based on high scores + lunch type  
- ✅ **Performance Banding**: Excellent, Good, Average, Needs Help  
- ✅ **Top Gender + Lunch Group by Avg Score**  
- ✅ **Most Consistent Parent Education Level**: Lowest standard deviation

---

## 🔧 SQL Concepts Used

- `CASE`, `ROUND`, `STDDEV`, `GROUP BY`, `ORDER BY`, `LIMIT` 
- Analytical expressions for calculated insights

---

## 📌 Project Tools

- 🛢️ MySQL  
- 📊 Excel  
- 💻 GitHub for version control

---

## 👤 Author

**Navin J**  
📅 Date: 11 July 2025

---

## ⭐ If you find this useful, feel free to star the repo!

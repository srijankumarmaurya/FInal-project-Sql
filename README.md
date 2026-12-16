# University Course Management System

A MySQL final project that builds a small university database and uses it to practice every major SQL skill: CRUD, joins, subqueries, aggregation, date and string functions, window functions, and `CASE`.

| | |
|---|---|
| **Database** | `UniversityDB` |
| **Tables** | 5 |
| **Queries** | 16 tasks |
| **Engine** | MySQL 8.0+ |
| **Script** | `university_course_management.sql` |

---

## Overview

A university needs to keep track of its students, the courses on offer, the instructors who teach, the departments they belong to, and which student has joined which course. This project turns that idea into a working database and then answers real questions about it, such as:

- Who enrolled after 2022?
- Which courses are popular (more than 5 students)?
- Which students take both SQL and Data Structures?
- How many students does each department have?
- Who counts as a Senior student and who is a Junior?

The whole project is a single SQL file that you can run from top to bottom.

---

## Database Diagram

```mermaid
erDiagram
    DEPARTMENTS ||--o{ COURSES : offers
    DEPARTMENTS ||--o{ INSTRUCTORS : employs
    STUDENTS ||--o{ ENROLLMENTS : makes
    COURSES ||--o{ ENROLLMENTS : receives

    DEPARTMENTS {
        int DepartmentID PK
        varchar DepartmentName
    }
    STUDENTS {
        int StudentID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        date BirthDate
        date EnrollmentDate
    }
    INSTRUCTORS {
        int InstructorID PK
        varchar FirstName
        varchar LastName
        varchar Email UK
        int DepartmentID FK
        decimal Salary
    }
    COURSES {
        int CourseID PK
        varchar CourseName
        int DepartmentID FK
        int Credits
    }
    ENROLLMENTS {
        int EnrollmentID PK
        int StudentID FK
        int CourseID FK
        date EnrollmentDate
    }
```

**How to read it**

- A **department** offers many courses and employs many instructors.
- A **student** can join many courses, and a **course** can have many students. The `ENROLLMENTS` table sits in the middle and connects the two.
- `PK` is a primary key, `FK` is a foreign key and `UK` is a unique column.

---

## Tables at a Glance

| Table | What it stores | Rows in sample data |
|-------|----------------|:-------------------:|
| Departments | Academic departments | 3 |
| Students | Student details and joining date | 12 |
| Instructors | Teachers, their department and salary | 4 |
| Courses | Courses, their department and credits | 6 |
| Enrollments | Which student joined which course | 23 |

> The project sheet does not list a salary field for instructors, but one task asks for the highest instructor salary. So a `Salary` column was added to the Instructors table.

---

## Task Map

| No. | Task | SQL Used |
|:---:|------|----------|
| 1 | CRUD on all five tables | `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| 2 | Students who enrolled after 2022 | `YEAR()`, `WHERE` |
| 3 | Mathematics courses, limit 5 | `JOIN`, `LIMIT` |
| 4 | Courses with more than 5 students | `GROUP BY`, `HAVING` |
| 5 | Students in both SQL and Data Structures | Subqueries with `AND` |
| 6 | Students in either SQL or Data Structures | `IN`, `DISTINCT` |
| 7 | Average credits of all courses | `AVG()` |
| 8 | Highest Computer Science instructor salary | `MAX()`, `JOIN` |
| 9 | Students per department | `LEFT JOIN`, `COUNT(DISTINCT)` |
| 10 | Students with their courses | `INNER JOIN` |
| 11 | All students with their courses, if any | `LEFT JOIN` |
| 12 | Students in courses with more than 10 students | Subquery |
| 13 | Year of enrollment | `YEAR()` |
| 14 | Instructor full name | `CONCAT()` |
| 15 | Running total of enrollments | `SUM() OVER()` |
| 16 | Senior or Junior label | `CASE`, `DATE_SUB()` |

---

## Quick Check: Expected Results

Use these to confirm your output is right after running the script.

| Task | What you should see |
|:----:|---------------------|
| 2 | 6 students (Rahul, Priya, Karan, Sneha, Meera, Diya) |
| 3 | 3 courses (Data Structures, Calculus, Linear Algebra) |
| 4 | Introduction to SQL with 11 students and Data Structures with 6 |
| 5 | John, Jane, Rahul, Amit, Neha and Rohan |
| 7 | Average credits = `3.5` |
| 8 | Highest salary = `92000.00` |
| 9 | Computer Science 11, Mathematics 10, Physics 1 |
| 11 | Diya Nair appears with an empty (`NULL`) course |
| 12 | Students 1 to 11 (everyone enrolled in Introduction to SQL) |
| 15 | Running total ends at `23` (2, 6, 12, 17, 21, 23 by date) |
| 16 | Today: 6 Seniors and 6 Juniors (changes as time passes) |

---

## Technologies Used

| Tool | Use |
|------|-----|
| MySQL 8.0+ | Database engine (window functions need version 8) |
| MySQL Workbench | Running the script and viewing results |
| VS Code | Editing the SQL file |
| Git and GitHub | Version control and hosting |

---

## Project Structure

```
├── university_course_management.sql   
└── README.md
└── output.txt                  
```

---

## Getting Started

### 1. Get the project

```bash
git clone https://github.com/<your-username>/Finalproject_SQL.git
cd Finalproject_SQL
```

### 2. Run the script

**MySQL Workbench**

1. Connect to your local server.
2. Choose **File > Open SQL Script** and select `university_course_management.sql`.
3. Click the lightning bolt to run everything.

**Command line**

```bash
mysql -u root -p < university_course_management.sql
```

### 3. Check that it worked

```sql
USE UniversityDB;
SHOW TABLES;
SELECT COUNT(*) FROM Enrollments;   -- should return 23
```

The script drops and rebuilds all tables each time, so you can run it as often as you like.

---

## Troubleshooting

| Problem | Fix |
|---------|-----|
| Error near `OVER` | Your MySQL is older than 8.0. Upgrade to 8.0 or newer. |
| `Duplicate entry` error | An old copy of the data is stuck. Run the full script again from the top so the tables are rebuilt. |
| Task 16 gives different labels | It uses today's date, so the Senior and Junior split changes over time. |

---

## What This Project Covers

- Designing tables with primary keys, foreign keys, unique and not null rules
- Connecting tables through a linking (junction) table
- Filtering and grouping with `WHERE`, `GROUP BY` and `HAVING`
- Writing subqueries and all the common joins
- Working with dates, text and numbers using built-in functions
- Using window functions and `CASE` to build running totals and labels

---

## Author

**SRIJAN KUMAR MAURYA**
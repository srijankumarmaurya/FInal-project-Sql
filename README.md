# 1. Project Title

**University Course Management System**
*A MySQL final project covering CRUD, joins, subqueries, functions, window functions and CASE*

---

# 2. Project Description

The University Course Management System is a MySQL database project that stores and analyses the data of a university: its **students, courses, instructors, enrollments and departments**.

The project builds the database from scratch (tables, keys, constraints and sample data) and then solves **16 SQL tasks** on it, such as:

- Who enrolled after 2022?
- Which courses have more than 5 students?
- Which students take both Introduction to SQL and Data Structures?
- How many students does each department have?
- Which students are Seniors and which are Juniors?

Everything is written in one SQL file, `university_course_management.sql`, that runs from top to bottom.

### Database Diagram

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

- A **department** offers many courses and employs many instructors.
- A **student** can join many courses, and a **course** can have many students. The `ENROLLMENTS` table connects the two.
- `PK` is a primary key, `FK` is a foreign key and `UK` is a unique column.

---

# 3. Features

| No. | Feature | SQL Concept Used |
|:---:|---------|------------------|
| 1 | Create, read, update and delete records in all 5 tables | `INSERT`, `SELECT`, `UPDATE`, `DELETE` |
| 2 | Find students who enrolled after 2022 | `YEAR()`, `WHERE` |
| 3 | List Mathematics courses with a limit of 5 | `JOIN`, `LIMIT` |
| 4 | Show courses with more than 5 students | `GROUP BY`, `HAVING` |
| 5 | Find students enrolled in both SQL and Data Structures | Subqueries with `AND` |
| 6 | Find students enrolled in either SQL or Data Structures | `IN`, `DISTINCT` |
| 7 | Calculate the average credits of all courses | `AVG()` |
| 8 | Find the highest Computer Science instructor salary | `MAX()`, `JOIN` |
| 9 | Count students in each department | `LEFT JOIN`, `COUNT(DISTINCT)` |
| 10 | Show students with their courses | `INNER JOIN` |
| 11 | Show all students with their courses, if any | `LEFT JOIN` |
| 12 | Find students in courses with more than 10 students | Subquery |
| 13 | Extract the year from the enrollment date | `YEAR()` |
| 14 | Join instructor first and last name | `CONCAT()` |
| 15 | Running total of enrollments by date | `SUM() OVER()` |
| 16 | Label students as Senior or Junior | `CASE`, `DATE_SUB()` |

---

# 4. Technologies Used

| Technology | Purpose |
|------------|---------|
| MySQL 8.0+ | Database engine (window functions need version 8) |
| SQL | Creating tables, inserting data and writing queries |
| MySQL Workbench | Running the script and viewing results |
| VS Code | Writing and editing the SQL file |
| Git and GitHub | Version control and project hosting |

---

# 5. How to Run / Installation

### Requirements

- MySQL Server 8.0 or higher
- MySQL Workbench or the MySQL command-line client
- Git (optional)

### Step 1: Get the project

```bash
git clone https://github.com/<your-username>/Finalproject_SQL.git
cd Finalproject_SQL
```

### Step 2: Run the script

**Using MySQL Workbench**

1. Connect to your local MySQL server.
2. Go to **File > Open SQL Script** and select `university_course_management.sql`.
3. Click the lightning bolt button to run everything.

**Using the command line**

```bash
mysql -u root -p < university_course_management.sql
```

### Step 3: Check that it worked

```sql
USE UniversityDB;
SHOW TABLES;
SELECT COUNT(*) FROM Enrollments;   -- should return 23
```

> The script drops and rebuilds all tables each time, so you can run it as often as you like.

---

# 6. Project Structure

```
├── main.sql
├── output.txt
└── README.md                          
```

### Tables at a glance

| Table | What it stores | Rows in sample data |
|-------|----------------|:-------------------:|
| Departments | Academic departments | 3 |
| Students | Student details and joining date | 12 |
| Instructors | Teachers, their department and salary | 4 |
| Courses | Courses, their department and credits | 6 |
| Enrollments | Which student joined which course | 23 |

> The project sheet does not list a salary field for instructors, but one task asks for the highest instructor salary. So a `Salary` column was added to the Instructors table.

---

# 7. What I Learned

- Designing tables with primary keys, foreign keys, unique and not null rules
- Connecting two tables through a linking table (Enrollments)
- Performing CRUD operations on every table
- Filtering and grouping data with `WHERE`, `GROUP BY` and `HAVING`
- Writing subqueries and using `INNER` and `LEFT` joins
- Working with dates, text and numbers using built-in functions
- Building running totals with window functions
- Creating labels such as Senior and Junior with `CASE`

---

# Extra: Quick Check of Expected Results

Use this table to confirm your output after running the script.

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

# Extra: Troubleshooting

| Problem | Fix |
|---------|-----|
| Error near `OVER` | Your MySQL is older than 8.0. Upgrade to 8.0 or newer. |
| `Duplicate entry` error | Old data is stuck. Run the full script again from the top so the tables are rebuilt. |
| Task 16 gives different labels | It uses today's date, so the Senior and Junior split changes over time. |

---

## Author

**SRIJAN KUMAR MAURYA**
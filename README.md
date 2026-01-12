# student-placement-analysis
A mini SQL project analyzing student placements using a relational database.  Designed 2 tables: students and placements  Inserted realistic student and placement data  Performed analytical queries to extract insights:  Placed vs Unplaced students  Department-wise placement counts  Highest and lowest packages  Average package and CGPA analysis
# Student Placement Analysis using MySQL
This project analyzes student placement data using MySQL. 
It demonstrates how to design a relational database, insert realistic data, 
and perform analytical queries to extract meaningful insights about student placements and performance.
## Database Schema

### 1. Students Table
| Column        | Data Type | Description                        |
|---------------|-----------|------------------------------------|
| id            | INT       | Primary key, unique student ID     |
| name          | VARCHAR   | Student name                        |
| department    | VARCHAR   | Department / branch                 |
| cgpa          | DECIMAL   | Student CGPA                        |
| passout_year  | INT       | Graduation year                     |
| email         | VARCHAR   | Unique student email                |

### 2. Placement Table
| Column      | Data Type | Description                          |
|-------------|-----------|--------------------------------------|
| id          | INT       | Foreign key referencing students.id  |
| c_name      | VARCHAR   | Company name                          |
| package     | DECIMAL   | Salary package (in LPA)               |
| selected    | BOOL      | Placement status (TRUE = selected)    |
### Example Students
| id | name | department | cgpa | passout_year | email           |
|----|------|-----------|------|--------------|----------------|
| 1  | Ayan | CSE       | 7.8  | 2022         | ayan@gmail.com |
| 2  | Steve| IT        | 8.1  | 2020         | steve@gmail.com |

### Example Placements
| id | c_name      | package | selected |
|----|------------|---------|----------|
| 1  | TCS        | 6.5     | TRUE     |
| 3  | Wipro      | 4.5     | FALSE    |
## Analytical Queries

1. List all placed students with department, company, and package
2. Department-wise placement count
3. Highest & lowest packages
4. Average package of placed students
5. List of unplaced students
6. Average CGPA for placed vs unplaced students
## Key Learnings
- Designing relational databases with proper primary and foreign keys
- Using SQL joins (INNER JOIN, LEFT JOIN) effectively
- Aggregation functions: COUNT(), AVG(), MAX(), MIN()
- Conditional logic with CASE statements
- Extracting meaningful business insights from structured data

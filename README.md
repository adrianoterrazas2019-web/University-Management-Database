# University Management Database

## Author

Edson Adriano Terrazas Zapata  
GISMA University of Applied Sciences  
BSc Data Science and AI in Digital Business  
B103 Databases and Big Data

## Project Description

The University Management Database is a relational database developed using MySQL.

The purpose of this project is to manage academic information within a university. The database stores information about students and teachers. It also manages courses and enrollments and records student grades.

## Video Demonstration

[Watch the video demonstration](https://drive.google.com/file/d/1yfF9Y0w9R_xEILMXGAvEON1oxWQwF533/view?usp=sharing)

## GitHub Repository

[University Management Database](https://github.com/adrianoterrazas2019-web/University-Management-Database)

## Database Structure

- Students - Stores student information.
- Teachers - Stores teacher information and departments.
- Courses - Stores courses and their assigned teachers.
- Enrollments - Connects students with courses.
- Grades - Stores final grades.

## ER Diagram

![ER Diagram](ER-Diagram.png)

## Main Features

- Register students and teachers.
- Create courses.
- Enroll students in courses.
- Assign and update grades.
- Calculate student averages.
- Calculate course averages.
- Identify students with missing grades.
- Prevent duplicate enrollments.
- Validate grades between 0 and 100.

## Technologies Used

- MySQL Server 8.0.16 or later.
- MySQL Workbench.
- SQL.

## Installation and Execution

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Connect to your MySQL server.
4. Open University.sql.
5. Execute the complete script once using an empty database.
6. Refresh the schemas section.
7. Open the university_management database.

## Sample Data

| Table | Records |
| --- | --- |
| Students | 5 |
| Teachers | 2 |
| Courses | 3 |
| Enrollments | 8 |
| Grades | 7 |

## SQL Queries

| Query | Description |
| --- | --- |
| Q1 | Display courses and teachers |
| Q2 | Display student grades |
| Q3 | Calculate student averages |
| Q4 | Calculate course averages |
| Q5 | Identify missing grades |
| Q6 | Identify students without enrollments |
| Q7 | Filter Python enrollments by date |

## CRUD Operations

The project demonstrates four basic database operations.

- CREATE - Insert new records.
- READ - Retrieve existing information.
- UPDATE - Modify existing records.
- DELETE - Remove records.

## Database Constraints

- PRIMARY KEY
- FOREIGN KEY
- NOT NULL
- UNIQUE
- CHECK
- AUTO_INCREMENT

## Project Files

- University.sql - Database implementation and queries.
- ER-Diagram.png - Entity Relationship Diagram.
- README.md - Project documentation.

## Limitations and Future Improvements

The database currently supports one academic term and one final grade per enrollment.

Future improvements could include multiple semesters and student attendance records.

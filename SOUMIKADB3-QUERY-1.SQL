CREATE DATABASE SOUMIKADB3;
USE SOUMIKADB3;

-- CONSTRAINTS  (RULES FOR INPUT DATA)studentsdata
-- I : DATA INTEGRITY CONSTRAINTS  
--     UNIQUE, NOT NULL, PRIMARY KEY, DEFAULT, CHECK()
-- 1 . UNIQUE : UNIQUE KEY COL DOESN'T ACCEPT DUPILICATE VALUES
-- 2 . NOT NULL : not null key col doesn't accept empty or null values
-- 3 . primary key : pk col doesn't accept duplicate value and empty/null values.
                -- PK COL HAVE RELATIONSHIP WITH FOREGIN KEY COL OF ANOTHER TABLE.
-- *note : 1 table can have only 1 pk col.                
                
                
-- 4 . default : default key col inserts a predefined/given value automatically,
               -- if value not inserted by the user .
-- 5 . check(condition) : it inserts input value only if the given input condition is true (matched)

 -- II : REFERENTIAL DATA INTEGRITY CONSTRAINTS
 -- FORIEGN KEY


 CREATE TABLE students
 (
     id INT AUTO_INCREMENT UNIQUE NOT NULL,  -- auto serial num.
     rollno INT PRIMARY KEY,  -- no duplicates no empty null.
     stdname VARCHAR(25) NOT NULL,
     gender CHAR(1) NOT NULL,
     course VARCHAR(20) DEFAULT 'BCA', -- AUTOMATIC INSERT
     course_group VARCHAR (30),
     joindate DATE DEFAULT(CURRENT_DATE),  -- AUTOMATIC INSERT
     fee DECIMAL(10,2) CHECK(FEE>=50000 AND FEE<100000),
     discountper DECIMAL (4,2) DEFAULT 10.0,  -- AUTOMATIC INSERT
     discountAmt DECIMAL(10,2) GENERATED ALWAYS AS (FEE*discountper/100),
     tolfee DECIMAL (10,2) GENERATED ALWAYS AS (FEE-discountAmt)  
 );   
-- GENERATED ALWAYS AS (ARITHEMATIC EXPRESSIONS)
-- IS USED TO AUTOMATICALLY CALCULATE COL VALUES AND INSERT CALCULATED RESULT.

SELECT * FROM STUDENTS;

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9391,'SOUMIKA','F','BCA','ARTIFICIAL INTELLIGENCE','2023-08-04',50000,15);

INSERT INTO STUDENTS(rollno,stdname,gender,course_group,fee)
VALUES(9392,'SONY','F','MATHS',50000);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9393,'GOWRI SHANKAR','M','BCA','DATA SCIENCE','2023-08-04',55000,5);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9394,'KAVYA SREE','F','BCOM','COMPUTERS','2024-09-06',60000,15);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9395,'SWARNA','F','BCOM','COMPUTERS','2022-03-04',65000,10);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1231,'GREESHU','F','BSC','MATHEMATICS','2024-10-04',70000,20);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1232,'MOUNIKA','F','BSC','MATHEMATICS','2023-07-10',65000,10);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1233,'DEEPIKA','F','BTECH','ARTIFICIAL INTELLIGENCE','2021-08-09',75000,15);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1234,'SARATH','M','BTECH','CSC','2022-06-09',80000,20);

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(1235,'SUNNY','M','BTECH','ECE','2023-09-19',80000,20);

SELECT * FROM STUDENTS ORDER BY ID ASC;
SELECT last_insert_id();

 -- II : REFERENTIAL DATA INTEGRITY CONSTRAINTS
 -- FORIEGN KEY

-- **FK COL TARGETS PK COL OF ANOTHER TABLE
-- FK COL ACCEPTS/INSERTS INPUT DATA ONLY IF SAME(CORRESPONDING) VALUE EXIST IN THE PK COL TABLE
-- FK COL IS USED TO SET RELATIONSHIP BETWEEN TABLES ON COMMON COLUMN.

-- BOOKS TABLE IS PARENT TABLE TO CHILD TABLE StudentsBooks;
CREATE TABLE BOOKS
(
    ID INT AUTO_INCREMENT UNIQUE NOT NULL,
    bookcode CHAR(6) PRIMARY KEY,
    bookname varchar(25) not null
 );   
 
SELECT * FROM books;

INSERT INTO books(bookcode, bookname)
VALUES('CP-1', 'C PROGRAMMING');

INSERT INTO books(bookcode, bookname)
VALUES('CPP-2', 'C++ OOPS PROGRAMMING');

INSERT INTO books(bookcode, bookname)
VALUES('PY-1', 'PYTHON PROGRAMMING');

SELECT * FROM books;

-- DEFINE/CREATE CHILD TABLE StudentsBooks AND SET RELATIONSHIP
CREATE TABLE StudentBooks
(
    ID INT AUTO_INCREMENT UNIQUE NOT NULL,
    rollno INT PRIMARY KEY,  -- no duplicates no empty null.
    stdname VARCHAR(25) not null,
    bookcode CHAR(6),
    datetaken date,
    datereturn date,
    -- set FK relationship on bookcode PK col of books table
    foreign key(bookcode) REFERENCES books(bookcode)
 );   

SELECT * FROM StudentBooks;

INSERT INTO StudentBooks(rollno,stdname, bookcode, datetaken, datereturn)
values(123,'SOUMIKA', 'CP-1','2026-03-05','2026-04-09');


-- IF GIVEN BOOK CODE NOT EXIST IN BOOKS TABLE(PARENT TABLE)
-- FOREIGN KEY ERROR RAISES
INSERT INTO StudentBooks(rollno,stdname, bookcode, datetaken, datereturn)
values(124,'SUNNY', 'CPP-10','2025-03-09','2025-04-11');

INSERT INTO StudentBooks(rollno,stdname, bookcode, datetaken, datereturn)
values(124,'SUNNY', 'CPP-2','2026-03-05','2026-04-09');

INSERT INTO StudentBooks(rollno,stdname, bookcode, datetaken, datereturn)
values(125,'SARATH', 'HTML','2026-03-09','2026-04-017'); -- ERROR OCCURS BECAUSE HTML COURSE NOT EXSIST IN THE BOOKS TABLE


-- QUERIES
-- OLD STYLE
-- QUERY : TO DISPLAY DATA FROM MULTIPLE (BOTH) TABLES BOOKS AND STUDENTBOOKS ? ( implict join - old style)
SELECT books.bookcode, books.bookname,
Studentbooks.rollno, studentbooks.stdname,studentbooks.datetaken,studentbooks.datereturn 
FROM books, studentbooks    
WHERE books.bookcode = studentbooks.bookcode;

-- SQL JOINS
-- SQL JOINS -> 1.INNER JOIN
 
-- QUERY : TO DISPLAY DATA FROM MULTIPLE (BOTH) TABLES BOOKS AND STUDENTBOOKS ? ( sql inner join - modern style)
SELECT
      b.bookcode,b.bookname,
      s.stdname,s.datetaken,s.datereturn
      FROM books b INNER JOIN StudentBooks s ON b.bookcode = s.bookcode;

-- COMBINE ROWS FROM TWO TABLES USING MATCHING COLUMN
-- DISPLAYS SHOW ONLY RECORDS WHERE BOTH TABLES MATCH
-- ONLY SHOWS STUDENTS WHO TOOK VALID BOOKS


-- LEFT JOIN
-- ALL RECORDS FROM LEFT TABLE WILL BE SHOWN.
-- MATCHING DATA COMES RIGHT TABLE, IF NO MATCH -> NULL.
-- SHOWN ALL STUDENTS WHO HAVE TABLE BOOKS.

SELECT
      b.bookcode,b.bookname,
      s.stdname,s.datetaken,s.datereturn
      FROM books b LEFT JOIN StudentBooks s ON b.bookcode = s.bookcode;

-- RIGHT JOIN
-- ALL RECORDS FROM RIGHT TABLE WILL BE SHOWN.
-- AND MATCHING RECORDS FROM LEFT TABLE.




SELECT
      b.bookcode,b.bookname,
      s.stdname,s.datetaken,s.datereturn
      FROM books b RIGHT JOIN StudentBooks s ON b.bookcode = s.bookcode;
      
      
      -- VIEW --
-- VIEW DATA BASE OBJECT : View is a Virtual Table
-- View object contains select query.
-- View Doesn't contain query results.

SELECT * FROM STUDENTS ORDER BY ID ASC;

-- 1 : HOW TO CREATE VIEW?
CREATE VIEW ShowAllStds AS SELECT * FROM students;

-- 2 : HOW TO EXECUTE/RUN VIEW ?
SELECT * FROM ShowAllStds;
SELECT rollno, course, tolfee FROM ShowAllStds;

CREATE VIEW SHOWVALIDBOOKS AS SELECT
      b.bookcode,b.bookname,
      s.stdname,s.datetaken,s.datereturn
      FROM books b INNER JOIN StudentBooks s ON b.bookcode = s.bookcode;

SELECT * FROM SHOWVALIDBOOKS;

CREATE VIEW SHOWBOOKSANDSTUDENTS AS SELECT
      b.bookcode,b.bookname,
      s.stdname,s.datetaken,s.datereturn
      FROM books b LEFT JOIN StudentBooks s ON b.bookcode = s.bookcode;

SELECT * FROM SHOWBOOKSANDSTUDENTS;

-- SYNTAX OR RULE OR USAGE : DROP VIEW viewname;


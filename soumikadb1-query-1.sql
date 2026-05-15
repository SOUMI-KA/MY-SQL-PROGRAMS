-- mysql single comment

/*


my sql
multi-line
comments

*/

-- HOW TO CREATE NEW DATABASE   (only once)?
CREATE DATABASE soumikaDB1;

use soumikaDb1; -- opens DB and keeps active


-- HOW TO CREATE A NEW TABLE STUDENTsDATA (only once).   DDL COMMAND DATA DEFINITION LANGUAGE
-- Creating table with columns to store rows
CREATE TABLE studentsData

(
	id int auto_increment not null unique,
    -- this id auto_increment column generates serial numberr automatically,
    -- ass soon as a new row inserted
    -- here id column doesn't insert empty value and duplicate value.
    stdname varchar(25), -- stores name upto 25 chars max (dynamic size)
    gender char(1), -- stores only 1 char M or F (fixed size)
    course varchar(30),
    fee decimal(10,2), -- 8 digits integer part, 2 digits deccimal part
    joindate date

);
-- DISPLAY LOGICAL STUCTURE OF A GIVEN TABLE ?
describe  studentsData;


SHOW TABLES; -- displays all table NAMES from the current data base

-- HOW TO QUERY AND DISPLAY TABLE DATA. DQL: DATA QUERY LANGUAGE
select * from studentsData;


-- how to insert row in a table using insert command?  DML: DATA MANIPULATION LANGUAGE
INSERT INTO  studentsData(stdname, gender, course, fee, joindate)
values('SOUMIKA','F', 'BCA', 50000, '2023-08-04'); -- MYSQL DATE: YYYY-MM-DD 

select * from studentsData;

INSERT INTO  studentsData(stdname, gender, course, fee, joindate)
values('MOUNIKA','F', 'BSC', '25000', '2023-05-04'); -- MYSQL DATE: YYYY-MM-DD

select * from studentsData;

INSERT INTO  studentsData(stdname, gender, course, fee, joindate)
values('DEEPIKA','F', 'BCOM', '50000', '2024-10-05'); -- MYSQL DATE: YYYY-MM-DD 

select * from studentsData;

INSERT INTO  studentsData(stdname, gender, course, fee, joindate)
values('SARATH','F', 'BCOM', '75000', '2020-06-09'); -- MYSQL DATE: YYYY-MM-DD 

select * from studentsData;

INSERT INTO  studentsData(stdname, gender, course, fee, joindate)
values('PRAKASH','F', 'BTECH', '65000', '2022-08-09'); -- MYSQL DATE: YYYY-MM-DD 

select * from studentsData;


INSERT INTO  studentsData(stdname, gender, course, fee, joindate)
values('','F', 'BTECH', '65000', '2022-08-09'); -- MYSQL DATE: YYYY-MM-DD 

 USe soumikadb1;
-- 5 QUERIES
 
 -- 5.1 QUERY :  display all student records.
 SELECT * FROM studentsdata;
 
 -- 5.2 QUERY : display only student names.
 SELECT stdname FROM studentsdata;
 
 -- 5.3 QUERY : display only students names & courses.
 SELECT stdname,course FROM studentsdata;
 
 -- 5.4 filter query:
 -- show only female students.
 SELECT * FROM studentsdata WHERE gender= 'F';
 
 -- 5.5 QUERY : show students in bsc course.
 SELECT * FROM studentsdata WHERE course='BSC';
 
 -- 5.6 QUERY : show students who paid more than 50000.
SELECT * FROM studentsdata WHERE fee>50000;
SELECT * FROM studentsdata WHERE fee<50000;
SELECT * FROM studentsdata WHERE fee<=50000;
SELECT * FROM studentsdata WHERE fee!=50000;
SELECT * FROM studentsdata WHERE fee<>50000;
SELECT * FROM studentsdata WHERE fee=75000;


-- 5.7 QUERY :  display students order by fee ascending (low - high).
 SELECT * FROM studentsdata ORDER BY fee ASC;
 
 use soumikadb1;
 
 -- 5.8 QUERY : display students order by fee Ascending (high-low).
 SELECT * FROM studentsdata ORDER BY fee DESC;

-- GROUP FUNCTIONS: COUNT(), MAX,MIN,SUM,AVG...

-- 5.9 QUERY : Display how many students are there?
SELECT count(*) FROM studentsdata;
SELECT COUNT(stdname) as'total stds' FROM studentsdata;

-- 5.9  COUNT()
-- QUERY : count num of stds in specific course.
SELECT COUNT(course) as ' total stds in bsc' FROM studentsdata WHERE course= 'bsc';

-- 5.9 SUM()

--  QUERY : tot fee of specific course.
SELECT sum(fee) AS 'TOTAL FEE OF BSC' FROM studentsdata WHERE course = 'BSC';


-- 5.9.1 QUERY : SUM OF FEES OF ALL STUDENTS?
SELECT SUM(FEE) AS 'GRAND TOTAL FEES' FROM studentsdata;

-- 5.10 QUERY : Display who paid highest fee?
SELECT  MAX(fee) FROM studentsdata;

-- 5.11 QUERY : Display who paid lowest fee?
SELECT MIN(fee) FROM studentsdata;

-- 5.12 QUERY : Display average fee of students?
SELECT avg(fee) FROM studentsdata;

-- 5.13 QUERY : Display students who joined after 2023.
SELECT * FROM studentsdata WHERE joindate > '2023-12-31';    -- AFTER GIVEN DATE
SELECT * FROM studentsdata WHERE joindate < '2023-12-31';    -- BEFORE GIVEN DATE

--  AND OR NOT (LOGICAL OPERATORS)
-- AND OPERATOR

-- 5.14 QUERY : Display students data those fee is between 30000 to 50000?
SELECT * FROM studentsdata WHERE FEE BETWEEN 30000 AND 50000; -- RANGE -- WE USE BETWEEN FOR NUMBERS ONLY
SELECT * FROM studentsdata WHERE FEE>= 30000 AND FEE<= 50000; -- RANGE

 -- 5.15 OUERY: Display only female students those studying bsc?
SELECT * FROM studentsdata WHERE gender='F' AND course='BSC';

-- 5.16 QUERY: Display btech students those joined after 2022-1-31?
SELECT * FROM studentsdata WHERE course='btech' AND joindate>='2022-1-31';

-- OR OPERATOR

-- 5.17 QUERY:  Display only students those joined in bca or btech?
SELECT * FROM studentsdata WHERE course= 'bca' OR course= 'btech';
SELECT * FROM studentsdata WHERE course= 'bca' OR course= 'mba';
SELECT * FROM studentsdata WHERE course IN('bca','btech');

-- NOT OPERATOR  

-- 5.18 QUERY : Display students those not joined in bsc course? (except bsc course)
SELECT * FROM studentsdata WHERE NOT course = 'bsc';
SELECT * FROM studentsdata WHERE  course != 'bsc';

-- 5.19 QUERY: Display students those fee not above 50000.(only below 50000)
SELECT * FROM studentsdata WHERE NOT FEE >= 50000; 

use soumikadb1;



-- IMP:  * WHERE IS USED TO APPLY ROW LEVEL CONDITION.
-- IMP: * GROUP BY IS USED TO APPLY GROUP LEVEL CONDITION.

-- USE GROUP FNs AND GROUP BY IN THE SELECT QUERY TO APPLY GROUP LEVEL CONDITION


-- SELECT GROUP BY

-- QUERY : DISPLAY COURSE WISE NUM OF STUDENTS,TOTAL FEE, HIGHEST FEE, LOWEST FEE, AVG FEE
SELECT COURSE, COUNT(STDNAME) AS 'TOTAL STDS', SUM(FEE) AS 'TOTAL FEE',
MAX(FEE) AS 'HIGHEST FEE', MIN(FEE) AS 'LOWEST FEE', AVG(FEE) AS 'AVERAGE FEE'
FROM studentsdata GROUP BY COURSE;


-- SUB QUERIES

--  QUERY INSIDE ANOTHER QUERY
-- THE OUTPUT OF INNER QUERY BECOMES INPUT TO THE OUTER QUERY.
SELECT * FROM studentsdata;

SELECT * FROM studentsdata WHERE COURSE = 'BTECH';
SELECT COURSE FROM studentsdata WHERE stdname = 'MOUNIKA';
-- QUERY EXECUTION : RIGHT TO LEFT

SELECT * FROM studentsdata WHERE COURSE = (SELECT COURSE FROM studentsdata WHERE stdname='MOUNIKA' );
-- INNER QUERY RETURNS COURSENAME AS OUTPUT. AND THE COURSENAME BECOMES INPUT TO THE OUTER QUERY
 
SELECT * FROM studentsdata;
-- INSERT INTO
-- COPY DATA FROM A TABLE INTO ANOTHER TABLE
-- (* THE 2 ND TABLE MUST EXIST WITH SAME STRUCTURE)
INSERT INTO studentsdata2 SELECT * FROM studentsdata;

-- CREATE NEW TABLE FROM EXISTING TABLE AND COPY DATA.
CREATE TABLE studentsdata2 AS SELECT * FROM studentsdata;

SELECT* FROM studentsdata2;

-- DML COMMANDS : INSERT, UPDATE, DELETE, 
-- UPDATE COMMAND IS USED TO MODIFY TABLE DATA.
-- TO UPDATE/DELETE, 1ST EXECUTE THIS COMMAND.
-- SET SQL_SAFE_UPDATES = 0; (OFF) 1 : (TRUE/ON)  0 : (FALSE/OFF)

-- UPDATE tablename set coulmnName = newValue WHERE uniqueColumnName = value;
SET SQL_SAFE_UPDATES = 0; -- ALLOWS UPDATE & DELETE

-- UPDATE NAME WITH NEW NAME FOR ID 4
UPDATE studentsdata2 SET stdname = 'MEENA KUMARI' WHERE ID = 4;

SELECT  * FROM studentsdata2;

-- update fee with 35000 for id 4
UPDATE Studentsdata2 SET FEE = 35000 WHERE ID =4;

-- UPDATE ALL NAMES (ENTIRE NAME COULMN) WITH SAME NAME
UPDATE studentsdata2 SET stdname = 'MEENA KUMARI';   --

-- UPDATE COURSE WITH NEW COURSE FOR ID 4.
UPDATE studentsdata2 SET COURSE= 'BCA' WHERE ID=4;


-- DELETE 
-- DELETE A SPECIFIC STUDENT WHOSE ID IS 4.
DELETE FROM studentsdata2 WHERE ID = 4;

SELECT * FROM studentsdata2;

-- DELETE ALL STUDENTS (DELETE ENTIRE TABLE ROWS)
DELETE FROM studentsdata2;

-- DROP
-- HOW TO DROP/DELETE A TABLE PERMANTLY 
DROP TABLE studentsdata2;

-- CREATE NEW TABLE FROM EXISTING TABLE AND COPY DATA.
CREATE TABLE studentsdata2 AS SELECT * FROM studentsdata;
SELECT * FROM studentsdata2;

-- TRUNCATE (DDL COMMAND)
-- DDL : TRUNCATE COMMAND IS USED TO DELETE ALL ROWS FROM TABLE
-- AND RESET TABLE STRUCTURE AND ALSO RESETS AUTO_INCREMENT COLUMN
-- DATA CANNOT BE ROLLED BACK (UNDO). USER CANNOT GET BACK THE DATA.

TRUNCATE TABLE studentsdata2;
 
 
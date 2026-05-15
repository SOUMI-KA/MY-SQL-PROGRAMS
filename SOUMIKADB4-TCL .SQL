-- set sql_safe_update = 0;
-- 0 off allows update & delete
-- 1 means ON prevents update and delete

-- TCL (TRANSCATION CONTROL COMMANDS)
-- MY SQL save changes to db/db objects automatically after executing a command.
-- because set autocommit = 1; is already on
-- commit tells to my sql to save data to db/db objects permanently.

-- 1 . COMMIT is usually executed just after the executing any dml command.
--  COMMIT;  save data permanently to db table
-- 2 . ROLLBACK means UNDO (cancel the very recent or last dml operations)
-- 3 . COMMIT & ROLLBACK eill be successful only when set autocommit = 0;
-- 4 . SAVEPOINT is used to assign a name to a DML transaction(commands).

-- Normally DML COMMAND INSERT /UPDATE /DELETE ARE AFFECTED PERMANENTLY
-- if dml command is started with transaction, then user can undo/cancel the DML OPERATION.

USE SOUMIKADB4;

SET autocommit =0; -- turn off automatic save . to commit/rollback manually.
START TRANSACTION; -- start tcl on dml command/operation

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9311,'KOWSHIK','M','BCOM','COMPUTERS','2022-03-04',65000,10);

SELECT * FROM STUDENTS ORDER BY ID ASC;

SELECT last_insert_id();
ROLLBACK; -- cancels recent dml operation/transaction

INSERT INTO STUDENTS(rollno,stdname,gender,course,course_group,joindate,fee,discountper)
VALUES(9311,'KOWSHIK','M','BCOM','COMPUTERS','2022-03-04',65000,10);

commit;  -- saves permanently . TCL transaaction ends.

ROLLBACK; -- now sql doesn't rollback dml transaction.

-- SAVEPOINT IS USED TO ASSIGN A NAME FOR A DML TRANSACTION
-- SQL CAN ROOLBACK 
SET autocommit = 0;
START TRANSACTION;

SELECT * FROM STUDENTS;

SAVEPOINT s1UpdateFee;
UPDATE students SET fee = 75000 WHERE rollno = 9391;

SAVEPOINT s2UpdateFee;
UPDATE students SET fee = 80000 WHERE rollno = 9391;

SAVEPOINT s3UpdateFee;
UPDATE students SET fee = 85000 WHERE rollno = 9391;

SAVEPOINT s4UpdateFee;
UPDATE students SET fee = 90000 WHERE rollno = 9391;

ROLLBACK TO s3UpdateFee;

-- here ROLLBACK TO s2 means sql will undo all transaction FROM s3

select * from students;

ROLLBACK;




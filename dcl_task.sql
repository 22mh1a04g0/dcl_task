create database student1;
create user 'student1'@'localhost'
identified by 'student@123';
 
 create database college_db;
 grant all privileges on college_db to 'student1'@'localhost';
 
 create table student(s_id int primary key,s_name varchar(50), marks int);
 grant select on student to 'student1'@'localhost';
 grant select,insert,update on student to 'student1'@'localhost';
 REVOKE insert
ON emp_details.student
FROM 'student1'@'localhost';
REVOKE all privileges
ON emp_details.student
FROM 'student1'@'localhost';
drop user 'student1'@'localhost';

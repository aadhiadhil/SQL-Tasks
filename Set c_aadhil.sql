-- SQL EXAMINATION PRACTICE – SET C
-- Extracted from the original five-set script.
-- Database: payroll
-- MySQL 8.0+

/************************************************************
                    SET 3 – STAFF PAYROLL
************************************************************/
CREATE DATABASE Payroll;
USE Payroll;

CREATE TABLE teams (
    team_id INT PRIMARY KEY,
    team_name VARCHAR(50),
    office_city VARCHAR(40)
);

CREATE TABLE staff (
    staff_id INT PRIMARY KEY,
    staff_name VARCHAR(60),
    age INT,
    city VARCHAR(40),
    salary DECIMAL(10,2),
    team_id INT
);

INSERT INTO teams VALUES
(11, 'Administration', 'Kochi'),
(12, 'Technology', 'Calicut'),
(13, 'Accounts', 'Bangalore'),
(14, 'Support', 'Chennai'),
(15, 'Operations', 'Mumbai'),
(16, 'Training', 'Delhi');

INSERT INTO staff VALUES
(1, 'Adithya', 26, 'Kochi', 32000, 11),
(2, 'Hiba', 29, 'Calicut', 48000, 12),
(3, 'Manu', 31, 'Bangalore', 52000, 13),
(4, 'Keerthi', 24, 'Chennai', 29000, 14),
(5, 'Sanjay', 35, 'Mumbai', 61000, 15),
(6, 'Riya', 27, 'Kochi', 43000, 12),
(7, 'Joel', 33, 'Calicut', 57000, 13),
(8, 'Amina', 25, 'Delhi', 30000, 11),
(9, 'Naveen', 28, 'Pune', 39000, 15),
(10, 'Sreya', 30, 'Kochi', 46000, NULL),
(11, 'Faisal', 32, 'Thrissur', 41000, NULL);

-- Q1. Display all information about the staff.

select*from staff;

-- Q2. Add a column named phone_number that can store up to 15 characters to the staff table.

alter table staff add column phone_number bigint;

-- Q3. Change the staff_name column so it can store up to 100 characters.

alter table staff modify staff_name varchar(100);

-- Q4. Change the salary of staff member Adithya to 35000.

update staff set salary="35000" where staff_name="adithya";
set sql_safe_updates=0;

-- Q5. Display the names and salaries of staff who are older than 25 and live in Kochi or Calicut.

select staff_name,salary,city from staff where age>25 and city="kochi" or city="calicut";

-- Q6. Find the total, average, highest and lowest salary, along with the number of staff members.

select sum(salary),avg(salary),max(salary),min(salary),count(staff_id) from staff;

-- Q7. Display the average salary for each team.

select team_id,avg(salary) from staff group by team_id;

-- Q8. Display the number of staff members in each team, from the largest team to the smallest.

select team_id,count(staff_id) as staff_count from staff group by team_id order by staff_count desc;

-- Q9. Display staff members earning more than 35000, arranged from the highest salary to the lowest.

select staff_name,salary from staff where salary>35000 order by salary desc;

-- Q10. Display the first four staff records when arranged from the highest salary to the lowest.

select staff_id,staff_name,salary from staff order by salary desc limit 4;

-- Q11. Display staff members who have not been assigned to a team.

select* from staff where team_id is null;

-- Q12. Display staff names and show 'Not Assigned' wherever their team ID is missing.

select staff_name,coalesce(team_id,"Not Assigned") as teams_id from staff; 

-- Q13. Display staff names in uppercase and show the number of characters in each name.

select upper(staff_name),length(staff_name) from staff;

-- Q14. Display staff names and salaries with 'Above 45000' for salaries greater than 45000 and '45000 or Below' otherwise.

select staff_name,salary, 
case
	when salary>45000 then "Above 45000"
    else "45000 or Below"
    end as salary_category
from staff;

-- Q15. Classify staff salaries as 'High' for 50000 or above, 'Medium' from 35000 to 49999, and 'Low' below 35000.

select staff_name,salary, 
case
	when salary>=50000 then "High"
    when salary between 35000 and 49999 then "Medium"
    when salary< 350000 then "low"
    end as salary_category
from staff;

-- Q16. Create a named temporary result containing staff members earning more than 40000 and display their names and salaries.

with hs as (select staff_id,staff_name,salary from staff where salary>40000) select* from hs;

-- Q17. Display each staff member with their team name. Show only records that have a matching team.

select s.staff_id,s.staff_name,t.team_name from staff s inner join teams t on s.team_id=t.team_id;

-- Q18. Display every staff member and their team details, including staff who have not been assigned to a team.

select s.staff_id,s.staff_name,t.team_id,t.team_name,t.office_city from staff s left join teams t on s.team_id=t.team_id;

-- Q19. Display every team and the staff members assigned to it, including teams with no staff members.

select s.staff_id,s.staff_name,t.team_name from staff s right join teams t on s.team_id=t.team_id;

-- Q20. Display all staff and all teams in one result, including records without a match on either side.

select s.staff_id,s.staff_name,t.team_name from staff s left join teams t on s.team_id=t.team_id
union
select s.staff_id,s.staff_name,t.team_name from staff s right join teams t on s.team_id=t.team_id;

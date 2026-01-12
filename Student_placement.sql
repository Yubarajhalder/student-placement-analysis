create database placement_analysis;
use placement_analysis;
create table students (
id int primary key,
name varchar(20),
department varchar(10),
cgpa decimal(3,2),
passout_year int,
email varchar(50) unique key
);
create table placement(
id INT,
FOREIGN KEY (id) REFERENCES students(id),
c_name varchar(30),
package decimal(4,2),
selected bool);
insert into students(id, name, department, cgpa, passout_year, email) values
(1,"Ayan","CSE",7.8,2022,"ayan@gmail.com"),
(2,"Steve","IT",8.1,2020,"steve@gmail.com"),
(3,"Holly","CSE",6.1,2024,"holly@gmail.com"),
(4,"Tomb","ECE",7.2,2020,"tomb@gmail.com"),
(5,"Joul","CSE",9.2,2020,"joul@gmail.com"),
(6,"Elly","IT",7.2,2024,"elly@gmail.com"),
(7,"Jin","ECE",9.4,2022,"jin@gmail.com"),
(8,"Alex","IT",5.2,2022,"alx@gmail.com"),
(9,"Naina","ECE",6.0,2024,"nan@gmail.com"),
(10,"Ley","ME",7.5,2024,"leysky@gmail.com");
INSERT INTO placement VALUES
(1, 'TCS', 6.50, TRUE),
(2, 'Infosys', 7.00, TRUE),
(3, 'Wipro', 4.50, FALSE),
(4, 'Capgemini', 5.80, TRUE),
(5, 'Google', 18.00, TRUE),
(6, 'Accenture', 6.20, FALSE),
(7, 'Microsoft', 15.00, TRUE),
(8, 'TCS', 3.50, FALSE),
(9, 'HCL', 4.20, FALSE),
(10, 'L&T', 7.20, TRUE);
select*from students;
select*from placement;
select students.name,students.department,placement.package,placement.c_name 
from students inner join placement on students.id=placement.id
where selected=true;
select students.department ,count(*) as Total_placed from students
 inner join placement on students.id=placement.id
where placement.selected=true
group by students.department;
select students.name,students.department,placement.package from 
students inner join placement on students.id=placement.id
where package=(select  max(package) from placement) or package=(select min(package) from placement);
select avg(package) as AVG_package from placement where selected=true;
select students.name from students left join placement on
students.id=placement.id where placement.selected=false;
SELECT
    CASE
        WHEN placement.selected = TRUE THEN 'Placed'
        ELSE 'Unplaced'
    END AS placement_status,
    AVG(students.cgpa) AS avg_cgpa
FROM students
LEFT JOIN placement ON students.id = placement.id
GROUP BY placement_status;



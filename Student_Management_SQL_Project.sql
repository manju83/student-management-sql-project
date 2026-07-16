create database student_management;
use student_management;
drop table students;
drop table courses;
drop table enrollments;
create table students(
  student_id int auto_increment primary key ,
  student_name varchar(50),
  age int,
  gender varchar(10),
  department varchar(30)
);
describe students;
create table courses(
 course_id int auto_increment primary key,
 course_name varchar(50),
 duration_months int
);
create table enrollments(
 enrollment_id int  auto_increment primary key,
 student_id int,
 course_id int,
 join_date date,
 foreign key(student_id)references students(student_id),
 foreign key(course_id)references courses(course_id)
);
 
insert into  students(student_name,age,gender,department)
values('Vaishnavi',20,'Female','ECE'),
       ('Manju',21,'Female','ECE'),
       ('Pavithra',20,'Female','CSC'),
       ('Lavanya',22,'Female','EEE'),
       ('Ajitha',22,'Female','EEE'),
       ('Sathiya',20,'Female','CSC');
select *from students;
insert into courses(course_name,duration_months)
values('Excel',2),
      ('SQL',2),
	  ('Python',3),
      ('Java',4),
      ('Power BI',4),
      ('Tableau',3);
select *from courses;
insert into enrollments(student_id,course_id,join_date)
values(1,1,'2026-07-01'),
       (2,2,'2026-07-02'),
       (3,3,'2026-07-03'),
       (4,4,'2026-07-04'),
       (5,5,'2026-07-05'),
       (6,6,'2026-07-06');
select *from enrollments;
select 
    s.student_name,
    c.course_name,
    e.join_date
from enrollments e
inner join students s
on e.student_id = s.student_id
inner join courses c
on e.course_id = c.course_id;
SELECT
    s.student_name,
    c.course_name,
    e.join_date
from students s
left join enrollments e
on s.student_id = e.student_id
left join courses c
on e.course_id = c.course_id;
SELECT
    s.student_name,
    c.course_name,
    e.join_date
from students s
right join enrollments e
on s.student_id = e.student_id
right join courses c
on e.course_id = c.course_id;
select *from students
order by age asc;
select count(*) as total_students
from students;
select avg(age) as average_age
from students;
select max(age) as highest_age
from students;
select min(age) as lowest_age
from students;
select  sum(duration_months) as total_duration
from courses;
select department, count(*) as total_students
from students
group by department;
set sql_safe_updates = 0;
update students
set department = 'CSE'
where student_name = 'Manju';
create view student_course_details AS
select
    s.student_name,
    s.department,
    c.course_name,
    e.join_date
from students s
join enrollments e
on s.student_id = e.student_id
join courses c
on c.course_id = e.course_id;
select *from student_course_details;
create index idx_department
on students(department);
show index from students;
select count(*) as total_students
from students;
SELECT department, COUNT(*) AS total_students
from students
group by department;
select c.course_name,
count(*) as total_students
from enrollments e
join courses c
on e.course_id = c.course_id
group by c.course_name;
create database college_attendance;
use college_attendance;

create table students (
    student_id int primary key,
    student_name varchar(50),
    branch varchar(15)
);

create table subjects (
    sub_id int primary key,
    sub_name varchar(20)
);

create table attendance (
    attendance_num int primary key,
    student_id int,
    subject_id int,
    attendance_date date,
    status varchar(50)
);

insert into students values
(101, 'Rahul', 'CSE'),
(102, 'Priya', 'ECE'),
(103, 'Arjun', 'CSE'),
(104, 'Sneha', 'EEE');

insert into subjects values
(1, 'DBMS'),
(2, 'Operating Systems'),
(3, 'Computer Networks');

insert into attendance values
(1, 101, 1, '2026-06-01', 'Present'),
(2, 102, 1, '2026-06-01', 'Absent'),
(3, 103, 1, '2026-06-01', 'Present'),
(4, 104, 1, '2026-06-01', 'Present'),
(5, 101, 2, '2026-06-02', 'Absent'),
(6, 102, 2, '2026-06-02', 'Present'),
(7, 103, 2, '2026-06-02', 'Present'),
(8, 104, 2, '2026-06-02', 'Absent');

select * from students;
select * from subjects;
select * from attendance;

select s.student_name, a.attendance_date
from students s
join attendance a on s.student_id = a.student_id
where a.status = 'Absent';

select s.student_name
from students s
join attendance a on s.student_id = a.student_id
where a.subject_id = 1
and a.status = 'Present';


select s.student_name,
count(*) as total_classes
from students s
join attendance a on s.student_id = a.student_id
group by s.student_name;


select s.student_name,
round(
sum(case when a.status = 'Present' then 1 else 0 end)
* 100.0 / count(*), 2
) as attendance_percentage
from students s
join attendance a on s.student_id = a.student_id
group by s.student_name;
drop database if exists edu_pro;
create database edu_pro;
use edu_pro;

create table teachers(
id varchar(5) primary key,
full_name varchar(50) not null,
salary decimal(18,2) not null
);

create table courses(
id varchar(5) primary key,
course_name varchar(50) not null,
teacher_id varchar(5),
foreign key(teacher_id)references teachers(id),
credits int not null,
tution_fee decimal(18,2) not null
);

create table students(
id varchar(5) primary key,
full_name varchar(50) not null,
date_of_birth date not null,
gender enum ('F','M') not null
);

create table enrollments(
id int primary key auto_increment,
student_id varchar(5) not null,
foreign key(student_id) references students (id),
course_id varchar(5) not null,
foreign key(course_id)references courses (id),
e_date datetime default (now()),
score decimal(4,2)
);

INSERT INTO teachers (id, full_name, salary) VALUES
('GV01', 'Nguyễn Văn An', 15000000),
('GV02', 'Trần Thị Bình', 18000000),
('GV03', 'Lê Hoàng Nam', 20000000);

INSERT INTO courses (id, course_name, teacher_id, credits, tution_fee) VALUES
('CS01', 'Lập trình Web', 'GV01', 3, 3000000),
('CS02', 'Cơ sở dữ liệu', 'GV02', 3, 3500000),
('CS03', 'Cấu trúc dữ liệu', 'GV01', 4, 4000000),
('CS04', 'Trí tuệ nhân tạo', 'GV03', 4, 5000000),
('CS05', 'IT', 'GV02', 3, 3200000),
('CS06', 'Kỹ năng mềm', NULL, 2, 1500000);

INSERT INTO students (id, full_name, date_of_birth, gender) VALUES
('SV01', 'Phạm Minh Tuấn', '2004-05-12', 'M'),
('SV02', 'Hoàng Ngọc Mai', '2004-11-20', 'F'),
('SV03', 'Nguyễn Bích Phương', '2003-02-15', 'F'),
('SV04', 'Đặng Văn Lâm', '2004-08-30', 'M'),
('SV05', 'Võ Thị Sáu', '2005-01-10', 'F'),
('SV06', 'Trần Quốc Toản', '2004-03-22', 'M'),
('SV07', 'Lý Tự Trọng', '2003-12-05', 'M'),
('SV08', 'Phan Bội Châu', '2004-07-18', 'M'),
('SV09', 'Nguyễn Thị Minh Khai', '2005-09-25', 'F'),
('SV10', 'Lê Văn Tám', '2004-04-04', 'M');

INSERT INTO enrollments (student_id, course_id, e_date, score) VALUES
('SV01', 'CS01', '2024-01-10', 8.5),
('SV01', 'CS02', '2024-01-10', 7.0),
('SV02', 'CS01', '2024-01-11', 9.0),
('SV03', 'CS03', '2024-01-12', 6.5),
('SV04', 'CS02', '2024-01-12', 8.0),
('SV05', 'CS04', '2024-01-13', 4.5),
('SV06', 'CS05', '2024-01-14', 8.0),
('SV07', 'CS01', '2024-01-15', 5.5),
('SV08', 'CS03', '2024-01-16', 9.5),
('SV09', 'CS04', '2024-01-17', 4.0),
('SV10', 'CS05', '2024-01-18', 6.0),
('SV01', 'CS06', '2024-01-19', 10.0),
('SV02', 'CS06', '2024-01-20', 8.5),
('SV03', 'CS01', '2024-02-01', NULL), 
('SV04', 'CS04', '2024-02-02', NULL); 

update teachers
set salary  = salary*1.1
where id = (
select teacher_id
from courses
where course_name ='IT'
);

select * from teachers;

select c.*, t.full_name
from courses as c left join teachers as t
on c.teacher_id = t.id;

select * from students
where year(date_of_birth) = '2005';

select s.full_name, s.id, e.score
from students as s inner join enrollments as e inner join courses as c
on e.student_id = s.id and c.id = e.course_id
where c.course_name = 'Lập trình Web'
order by e.score desc;

select s.full_name, c.course_name, t.full_name
from students as s inner join enrollments as e inner join courses as c inner join teachers as t
on e.student_id = s.id and c.id = e.course_id and t.id = c.teacher_id;

select t.full_name,count(c.id) as amount_of_course
from teachers as t inner join courses as c
on t.id = c.teacher_id
group by t.full_name;

select course_name,sum(credits*tution_fee)as total_income
from courses
group by course_name;

select s.full_name, count(e.id) as amount_of_course
from students as s inner join enrollments as e
on s.id = e.student_id
group by s.full_name
having amount_of_course >= 3;

select c.course_name, avg(e.score)as avg_score
from courses as c inner join enrollments as e
on c.id = e.course_id
 group by c.course_name
 having avg_score < 5.0;
 
 
 
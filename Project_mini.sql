create database Ex04thuchanh;
use Ex04thuchanh;

create table student (
    student_id int primary key auto_increment,
    full_name varchar(30) not null,
    email varchar(30) unique,
    phone_number varchar(10)
);

create table course (
    course_id int primary key auto_increment,
    course_name varchar(30) not null,
    credit int not null check (credit > 0)
);

create table enrollment (
    student_id int,
    course_id int,
    grade decimal(3,2) default 0,
    primary key (student_id, course_id),
    foreign key (student_id) references student(student_id),
    foreign key (course_id) references course(course_id)
);

insert into student (student_id, full_name, email, phone_number)
values
    (1, 'Nguyễn Tiến A', 'thanha@gmail.com', '0368318201'),
    (2, 'Nguyễn Tiến B', 'thanhb@gmail.com', '0368318202'),
    (3, 'Nguyễn Tiến C', 'thanhc@gmail.com', '0368318203'),
    (4, 'Nguyễn Tiến D', 'thanhd@gmail.com', '0368318204'),
    (5, 'Nguyễn Tiến E', 'thanhe@gmail.com', '0368318205');

insert into course (course_id, course_name, credit)
values
    (1, 'Java', 4),
    (2, 'Frontend', 6),
    (3, 'ReactJs', 8),
    (4, 'Python', 4),
    (5, 'C++', 4);

insert into enrollment (student_id, course_id, grade)
values
    (1, 1, 8.5),
    (2, 2, 7.0),
    (3, 3, 9.0),
    (4, 4, 6.5),
    (5, 5, 8.0);

update enrollment
set grade = 9.0
where student_id = 2 and course_id = 3;

select full_name, email, phone_number
from student;

delete from course
where course_id = 101;

-- Không thể xóa khóa học có mã 101 nếu khóa học đang được chiếu đến trong bảng enrollment
-- vì đã foreign key lên không cho phép xóa dữ liệu ở bảng cha khi còn dữ liệu liên quan ở bảng con.

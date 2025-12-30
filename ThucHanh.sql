create database session4;
use session4;

Create table Student (
    student_id int primary key,
    full_name varchar(100) not null,
    email varchar(100) unique,
    phone varchar(15)
);

create table Course (
    course_id int primary key,
    course_name varchar(100) not null,
    credit int not null check(credit > 0)
);

create table Enrollment (
    student_id int,
    course_id int,
    grade decimal(4,1) default 0,

    primary key (student_id, course_id),

   foreign key (student_id) references Student(student_id),
	foreign key(course_id) references Course(course_id)
);

insert into Student values
(1, 'Nguyễn Văn A', 'a@gmail.com', '0901111111'),
(2, 'Trần Thị B', 'b@gmail.com', '0902222222'),
(3, 'Lê Văn C', 'c@gmail.com', '0903333333'),
(4, 'Phạm Thị D', 'd@gmail.com', '0904444444'),
(5, 'Hoàng Văn E', 'e@gmail.com', '0905555555');

insert into Course values
(101, 'Lập trình C', 3),
(102, 'Cơ sở dữ liệu', 3),
(103, 'Cấu trúc dữ liệu', 4),
(104, 'Mạng máy tính', 3),
(105, 'Hệ điều hành', 4);

insert into Enrollment values
(1, 101, 7.5),
(2, 103, 8.0),
(3, 101, 6.5),
(4, 102, 9.0),
(5, 105, 7.0);

update Enrollment
set grade = 9.0
where student_id = 2 and course_id = 103;

select full_name, email, phone from Student;

delete from Course where course_id = 101;

--  Nếu hệ thống báo lỗi không cho xóa vì
-- Không thể xóa khóa học có mã 101 vì khóa học này
-- đang được tham chiếu trong bảng Enrollment.
-- Ràng buộc  foreign key không cho phép xóa
-- khi vẫn còn sinh viên đã đăng ký khóa học đó.






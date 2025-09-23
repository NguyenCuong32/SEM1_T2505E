-- 1. Tạo database
create database StudentInformationSystem
go
use StudentInformationSystem
go
create table [User](
Username nvarchar(30),
[Password] nvarchar(256),
Fullname nvarchar(40)
primary key (Username)
)

go
create table Role(
RoleId nvarchar(10),
RoleName nvarchar(30),
primary key (RoleId)
)

create table UserRole(
Username nvarchar(30),
RoleId nvarchar(10),
primary key (Username,RoleId),
foreign key (Username) REFERENCES [User] (Username),
foreign key (RoleId) REFERENCES Role(RoleId)
)
--  Thêm mới dữ liệu

Insert into Role(RoleId,RoleName) values (N'SA',N'Supper admin')
Insert into Role(RoleId,RoleName) values (N'TE', N'Teacher')
Insert into Role(RoleId,RoleName) values (N'ST',N'Student')

-- Thêm mới dữ liệu vào bảng User

Insert into [User](Username,Password,Fullname) values (N'hoatq',N'fdfsđfsdfá6sđfsdf7sdfs8dfsdfsd',N'Trịnh Quang Hoa')
Insert into [User](Username,Password,Fullname) values (N'namnt',N'fdfsđfsdfá6sđfsdf7sdfs8dfsdfsd',N'Nguyễn Thanh Nam')

Insert into UserRole(Username,RoleId) values (N'hoatq',N'SA')
Insert into UserRole(Username,RoleId) values (N'hoatq',N'TE')
Insert into UserRole(Username,RoleId) values (N'hoatq',N'ST')

Insert into UserRole(Username,RoleId) values (N'namnt',N'ST')


-- Lấy dữ liệu

select * from [User]

select * from [Role]

select * from UserRole

-- 1. Tôi muốn lấy ra những user có role là student thì làm thế nào?
-- 2. Tôi muốn hiển thị thông tin về một user và role của họ.
-- Username		Fullame				RoleName
	hoatq		Trịnh quang hòa		Supper Admin
	hoatq		Trịnh quang hòa		Student
	hoatq		Trịnh quang hòa		Teacher
	namnt		Nguyễn Thanh Nam	Student
-- 1. Sử dụng mệnh đề where
select * from UserRole where RoleId ='ST'

-- 2. 
select B.Username,B.Fullname,C.RoleName from [UserRole] A 
								Join [User] B
								on A.Username = B.Username
								Join [Role] C
								on A.RoleId = C.RoleId
								where A.RoleId = 'ST'

-- Tạo các bảng 
create table SubjectTable(
	SubjectCode varchar(5),
	SubjectName nvarchar(30),
	Credit int ,
	primary key (SubjectCode)
)
go

create table StudentSubject(
	SubjectCode varchar(5),
	Username nvarchar(30),
	primary key (SubjectCode,Username),
	foreign key (Username) References [User](Username),
	foreign key (SubjectCode) References SubjectTable(SubjectCode)
)
go
create table Grade(
	GradeCode varchar(10),
	GradeName nvarchar(30),
	Factor float,
	primary key (GradeCode)
)

-- Thêm dữ liệu
insert into SubjectTable(SubjectCode,SubjectName,Credit) values (N'Java',N'Java language programing',3 )
insert into SubjectTable(SubjectCode,SubjectName,Credit) values (N'PyT',N'Python language programing',5 )
insert into SubjectTable(SubjectCode,SubjectName,Credit) values (N'Dart',N'Dart language programing',2 )

select * from SubjectTable
select * from [User]

insert into StudentSubject(SubjectCode,Username) values('Java','hoatq')
insert into StudentSubject(SubjectCode,Username) values('PyT','hoatq')
insert into StudentSubject(SubjectCode,Username) values('Dart','hoatq')

insert into StudentSubject(SubjectCode,Username) values('Java','namnt')
insert into StudentSubject(SubjectCode,Username) values('PyT','namnt')
insert into StudentSubject(SubjectCode,Username) values('Dart','namnt')

select * from StudentSubject 

-- Lấy lên danh sách tất cả sinh viên học các môn học
-- Họ tên		Tên môn học		Tín chỉ


select 
		C.Fullname,
		B.SubjectName,
		B.Credit
		from dbo.StudentSubject A 
		join dbo.SubjectTable B ON A.SubjectCode = B.SubjectCode
		join dbo.[User] C ON A.Username = C.Username
 
-- Lấy lên danh sách môn học của sinh viên namnt
-- Họ tên		Tên môn học		Tín chỉ


select 
		C.Fullname,
		B.SubjectName,
		B.Credit
		from dbo.StudentSubject A 
		join dbo.SubjectTable B ON A.SubjectCode = B.SubjectCode
		join dbo.[User] C ON A.Username = C.Username
			where A.Username = 'namnt'


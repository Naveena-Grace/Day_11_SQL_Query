create Table Students(
StudentId int primary key,
FullName varchar(100),
Age int,
Email varchar(100) unique
);

create Table Courses(
CourseID int primary key,
CourseName varchar(50),
credits int

);

create Table Enrollments(
EnrollmentID int primary key,
StudentId int,
CourseID int,
EnrollmentDate date
foreign key(StudentId) references Students(StudentId),
foreign key(CourseID) references Courses(CourseID)

);

Insert into Students(StudentId,FullName,Age,Email)
Values(1,'Raj',24,'Raj@gmail.com'),
      (2,'Aditi',25,'Aditi@gmail.com');

      Select *from Students;
      Insert into Courses(CourseID,CourseName,credits)
      Values(101,'C# with MSSQL',5),
            (102,'ASP.NET Core WIth Angular',6)
      Select *from Courses;

insert into Enrollments(EnrollmentID,StudentId,CourseID,EnrollmentDate)
Values(1,1,101,'2025-01-10'),
       (2,2,102,'2025-04-12');
      Select *from Enrollments;


update Students Set Age=22 where StudentId=1;

Select FullName,Age + 1 AS NextYear From Students where Age >22 and Email like '%gmail.com';


select s.FullName, c.CourseName, e.EnrollmentDate from Enrollments e join Students s on e.StudentId=s.StudentId join Courses c on e.CourseID=c.CourseID;
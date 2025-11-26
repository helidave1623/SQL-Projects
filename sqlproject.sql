--1.Student Records Database
create database student 
create table students(
   name varchar(50) not null,
   rollno int,
   department varchar(50),
   marks int
)
insert into students(name,rollno,department,marks) values 
('Mina',1,'Science',89),
('Tina',6,'Commerce',79),
('Vamika',7,'Arts',76),
('hetvi',2,'Commerce',80),
('Tisha',3,'Science',73),
('Hitansh',4,'Arts',79),
('Vedansh',5,'Science',90),
('Malav',8,'Commerce',92),
('Shiva',9,'Arts',93)

--Queries:-
-- SELECT * all students. 
select * from students
-- WHERE → students with marks > 80. 
select * from students where marks>80
--ORDER BY → rank students by marks. 
select *,rank() over(partition by department order by marks desc)as ranks from students
--GROUP BY → count students in each department. 
select department,count(*) as noofstud from students
group by department

--2.Library Management Database 
create database librarymanagement 

CREATE TABLE Authors (
    AuthorID INT PRIMARY KEY IDENTITY(1,1),
    AuthorName VARCHAR(100) NOT NULL,
    Country VARCHAR(50),
    BirthDate DATE
);

INSERT INTO Authors (AuthorName, Country, BirthDate)
VALUES
('J.K. Rowling', 'United Kingdom', '1965-07-31'),
('George Orwell', 'India', '1903-06-25'),
('Jane Austen', 'United Kingdom', '1775-12-16'),
('Mark Twain', 'United States', '1835-11-30')

CREATE TABLE Books (
    BookID INT PRIMARY KEY IDENTITY(1,1),
    Title VARCHAR(150) NOT NULL,
    AuthorID INT,
    Genre VARCHAR(50),
    PublishedYear INT,
    AvailableCopies INT,
    FOREIGN KEY (AuthorID) REFERENCES Authors(AuthorID)
)
 
INSERT INTO Books (Title, AuthorID, Genre, PublishedYear, AvailableCopies)
VALUES
('Harry Potter and the Philosopher''s Stone', 1, 'Fantasy', 1997, 5),
('1984', 2, 'Dystopian', 1949, 3),
('Pride and Prejudice', 3, 'Romance', 1813, 4),
('Adventures of Huckleberry Finn', 4, 'Adventure', 1884, 2)


CREATE TABLE Borrowers (
    BorrowerID INT PRIMARY KEY IDENTITY(1,1),
    BookId int,
    BorrowerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    Phone VARCHAR(15),
    MembershipDate DATE,
    foreign key (bookid) references books(bookid)

);

INSERT INTO Borrowers (BorrowerName, BookId,Email, Phone, MembershipDate)
VALUES
('Alice Johnson',1, 'alice@gmail.com', '9876543210', '2023-05-15'),
('Rahul Mehta',2, 'rahul.mehta@yahoo.com', '9988776655', '2024-01-20'),
('Sarah Khan',3 ,'sarah.khan@hotmail.com', '9123456789', '2024-09-10'),
('John Smith', 4,'john.smith@gmail.com', '9001122334', '2025-01-05')

--Queries:-
-- Use LIKE with % to search books by title keyword.
select * from books where Title like 'p%'

--3.Hospital Patient Database
create database hospitalpatient
CREATE TABLE Doctors (
    doctor_id INT PRIMARY KEY,
    doctor_name VARCHAR(50),
    specialization VARCHAR(50)
);
INSERT INTO Doctors VALUES
(1, 'Dr. Mehta', 'Cardiologist'),
(2, 'Dr. Shah', 'Neurologist'),
(3, 'Dr. Patel', 'Orthopedic')

CREATE TABLE Patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50),
    age INT,
    disease VARCHAR(50),
    doctor_id INT,
    FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id)
);
INSERT INTO Patients VALUES
(101, 'Riya Sharma', 65, 'Heart Disease', 1),
(102, 'Amit Verma', 58, 'Migraine', 2),
(103, 'Neha Singh', 72, 'Arthritis', 3),
(104, 'Rohan Das', 45, 'Back Pain', 3);


CREATE TABLE Treatments (
    treatment_id INT PRIMARY KEY,
    patient_id INT,
    treatment_date DATE,
    medicine VARCHAR(50),
    FOREIGN KEY (patient_id) REFERENCES Patients(patient_id)
)
INSERT INTO Treatments VALUES
(201, 101, '2025-10-01', 'Aspirin'),
(202, 102, '2025-10-05', 'Neurobion'),
(203, 103, '2025-10-10', 'Calcium Tablets'),
(204, 104, '2025-10-15', 'Pain Relief Gel');

--Queries:-
--Patients assigned to a doctor (JOIN)
 select pa.patient_name,dr.doctor_name,dr.specialization from Doctors as dr
 inner join Patients as pa
 on dr.doctor_id=pa.doctor_id
--WHERE age > 60
select * from Patients where age>60
--GROUP BY disease → number of cases per disease.
select disease,count(*) as noofcases from Patients
group by disease

--4.online movie database
create database movie

CREATE TABLE Movies (
    MovieID INT PRIMARY KEY,
    Title VARCHAR(100),
    Genre VARCHAR(50),
    DirectorID INT
);
INSERT INTO Movies VALUES
(1, 'Inception', 'Sci-Fi', 1),
(2, 'Love Aaj Kal', 'Romance', 2),
(3, 'Interstellar', 'Sci-Fi', 1),
(4, 'PK', 'Comedy', 2);

CREATE TABLE Directors (
    DirectorID INT PRIMARY KEY,
    DirectorName VARCHAR(50)
);
INSERT INTO Directors VALUES
(1, 'Christopher Nolan'),
(2, 'Rajkumar Hirani')

CREATE TABLE Actors (
    ActorID INT PRIMARY KEY,
    ActorName VARCHAR(50)
);

--Queries:-
--Movies by a director (WHERE). 
select m.Title,dr.DirectorName from movies as m
join directors as dr
on m.DirectorID=dr.DirectorID
where DirectorName='Rajkumar Hirani'
--- LIKE → find movies with 'Love' in title. 
select * from movies where title like 'love%'
-- GROUP BY genre → count of movies per genre. 
select Genre,count(*) as noofmovie from Movies
group by genre

--5.e-commerce database

create database ecommerce
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50)
);

INSERT INTO Customers VALUES
(1, 'Ravi Sharma', 'Delhi'),
(2, 'Neha Verma', 'Mumbai'),
(3, 'Sahil Khan', 'Pune');

CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Price DECIMAL(10,2)
);

INSERT INTO Products VALUES
(1, 'Laptop', 'Electronics', 750.00),
(2, 'Mobile', 'Electronics', 350.00),
(3, 'Shoes', 'Fashion', 80.00);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    ProductID INT,
    OrderAmount DECIMAL(10,2)
);

INSERT INTO Orders VALUES
(1, 1, 1, 750.00),
(2, 2, 3, 80.00);

--Queries:-
-- WHERE → orders above $500. 
select * from orders where OrderAmount>500
-- INNER JOIN → orders with customer details. 
select * from Customers as cus
inner join Orders as ord
on cus.CustomerID=ord.CustomerID
-- RIGHT JOIN → products never ordered. 
select pro.ProductID,pro.ProductName from Orders as ord
right join Products as pro
on pro.ProductID=ord.ProductID
where ord.OrderID is null
 --GROUP BY → sales by product category. 
select category,sum(price) totalsales from Products 
group by category

--6. Employee Payroll Database
create database employeepayroll 
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

INSERT INTO Departments VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance');

CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    DeptID INT,
    Salary DECIMAL(10,2)
);

INSERT INTO Employees VALUES
(1, 'Amit Singh', 1, 60000),
(2, 'Priya Nair', 2, 45000),
(3, 'Rohan Das', 3, 52000),
(4, 'Sneha Patel', 1, 72000);

--Queries:-
 --WHERE salary > 50,000. 
select * from Employees where Salary>50000
--INNER JOIN → employees with their department. 
select emp.EmpName,dep.DeptName from Employees as emp
inner join Departments as dep
on emp.DeptID=dep.DeptID
--GROUP BY department → average salary. 
select dep.DeptName,avg(emp.Salary) from Employees as emp
inner join Departments as dep
on emp.DeptID=dep.DeptID
group by Dep.DeptName
-- Handle duplicates → same employee in multiple salary records. 
select distinct EmpName,Salary from Employees

--7. College Admission Database 
create database collegeadmission
CREATE TABLE Applicants (
    ApplicantID INT PRIMARY KEY,
    Name VARCHAR(50),
    Marks INT
);
INSERT INTO Applicants VALUES
(1, 'Riya Sharma', 95),
(2, 'Kunal Mehta', 88),
(3, 'Aisha Khan', 92);

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50),
    Cutoff INT
);
INSERT INTO Courses VALUES
(1, 'B.Tech Computer Science', 90),
(2, 'BBA', 80),
(3, 'B.Com', 85);


CREATE TABLE Admissions (
    AdmissionID INT PRIMARY KEY,
    ApplicantID INT,
    CourseID INT
);
INSERT INTO Admissions VALUES
(1, 1, 1),
(2, 3, 1),
(3, 2, 2)

--Queries:-
-- WHERE cutoff marks > 90. 
select * from Courses where Cutoff>90
-- JOIN → applicants admitted to course.
select app.Name,app.Marks,cou.CourseName from Applicants as app
left join Admissions as admi
on app.ApplicantID=admi.ApplicantID
join Courses as cou
on cou.CourseID=admi.CourseID
-- ORDER BY → sort by rank. 
select *,RANK() over(order by marks desc)as Ranks from Applicants

--8. Food Delivery Database
create database fooddelivery 
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    Location VARCHAR(50)
)

INSERT INTO Customers VALUES
(1, 'Anjali Gupta', 'Delhi'),
(2, 'Rohit Verma', 'Mumbai'),
(3, 'Tina Patel', 'Delhi');

CREATE TABLE Restaurants (
    RestaurantID INT PRIMARY KEY,
    RestaurantName VARCHAR(50),
    Location VARCHAR(50)
);
INSERT INTO Restaurants VALUES
(1, 'Pizza Palace', 'Delhi'),
(2, 'Burger Hub', 'Mumbai');

CREATE TABLE Menu (
    MenuID INT PRIMARY KEY,
    RestaurantID INT,
    ItemName VARCHAR(50),
    Price DECIMAL(10,2)
);
INSERT INTO Menu VALUES
(1, 1, 'Veg Pizza', 300.00),
(2, 1, 'Cheese Pizza', 400.00),
(3, 2, 'Veg Burger', 150.00);

CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    RestaurantID INT,
    MenuID INT,
    OrderAmount DECIMAL(10,2)
)
INSERT INTO Orders VALUES
(1, 1, 1, 1, 300.00),
(2, 2, 2, 3, 150.00),
(3, 3, 1, 2, 400.00)

--Queries:-
-- JOIN → orders with restaurant details. 
select * from Restaurants as res
inner join orders as ord
on res.RestaurantID=ord.RestaurantID
-- GROUP BY → number of orders per restaurant.
select RestaurantName,count(*) as nooforders from Restaurants
group by RestaurantName

--9.Travel Booking Database
create database travelbooking
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50)
);
INSERT INTO Customers VALUES
(1, 'Arjun Singh', 'Delhi'),
(2, 'Meena Iyer', 'Chennai');

CREATE TABLE Flights (
    FlightID INT PRIMARY KEY,
    Destination VARCHAR(50),
    DepartureTime DATETIME
);
INSERT INTO Flights VALUES
(1, 'Mumbai', '2025-11-10 08:30:00'),
(2, 'Goa', '2025-12-01 14:00:00');

CREATE TABLE Tickets (
    TicketID INT PRIMARY KEY,
    CustomerID INT,
    FlightID INT,
    BookingDate DATE
);
INSERT INTO Tickets VALUES
(1, 1, 1, '2025-10-20'),
(2, 2, 2, '2025-10-22');

--Queries:-
--ORDER BY departure time. 
select * from Flights order by DepartureTime 
 --JOIN customers with tickets. 
select * from Customers as cus
join Tickets as tic
on cus.CustomerID=tic.CustomerID

--10.Inventory Management Database
create database inventorymanagement
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Stock INT,
    SupplierID INT
);
INSERT INTO Products VALUES
(1, 'Mouse', 15, 1),
(2, 'Keyboard', 8, 2),
(3, 'Monitor', 5, 1);

CREATE TABLE Suppliers (
    SupplierID INT PRIMARY KEY,
    SupplierName VARCHAR(50),
    City VARCHAR(50)
);
INSERT INTO Suppliers VALUES
(1, 'Tech Distributors', 'Delhi'),
(2, 'Global Supplies', 'Mumbai');

CREATE TABLE Purchases (
    PurchaseID INT PRIMARY KEY,
    ProductID INT,
    Quantity INT,
    PurchaseDate DATE
);
INSERT INTO Purchases VALUES
(1, 1, 10, '2025-09-10'),
(2, 3, 5, '2025-09-20');

--Queries:-
--WHERE stock < 10. 
select * from Products where stock<10
--join supplier with product details
select * from Products as pro
join Suppliers as sup
on pro.SupplierID=sup.SupplierID
--group by stock per suppliers
select sup.SupplierName,sum(pro.Stock) as totalstock from Products as pro
join Suppliers as sup
on pro.SupplierID=sup.SupplierID
group by sup.SupplierName

--11.Banking Database
create database banking
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    Name VARCHAR(50),
    City VARCHAR(50)
);
INSERT INTO Customers VALUES
(1, 'Suresh Kumar', 'Delhi'),
(2, 'Anita Verma', 'Pune');

CREATE TABLE Accounts (
    AccountID INT PRIMARY KEY,
    CustomerID INT,
    AccountType VARCHAR(20),
    Balance DECIMAL(10,2)
);
INSERT INTO Accounts VALUES
(1, 1, 'Savings', 55000.00),
(2, 2, 'Current', 78000.00);


CREATE TABLE Transactions (
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionDate DATE,
    Amount DECIMAL(10,2)
);
INSERT INTO Transactions VALUES
(1, 1, '2025-01-15', 5000.00),
(2, 2, '2025-02-20', 10000.00);

--Queries:-
-- WHERE transaction_date > '2023-01-01'. 
Select * from Transactions where TransactionDate>'2023-01-01'
-- JOIN → accounts with customer details. 
select * from Customers as cus 
join Accounts as acc
on cus.CustomerID=acc.CustomerID
--GROUP BY → total deposits by account type.
select AccountType,sum(Balance)as totaldeposite from Accounts
group by AccountType

--12.Music Database
create database music
CREATE TABLE Artists (
    ArtistID INT PRIMARY KEY,
    ArtistName VARCHAR(50)
);
INSERT INTO Artists VALUES
(1, 'Adele'),
(2, 'Arijit Singh'),
(3, 'Taylor Swift');


CREATE TABLE Albums (
    AlbumID INT PRIMARY KEY,
    AlbumName VARCHAR(50)
);
INSERT INTO Albums VALUES
(1, '25'),
(2, 'Soulful Melodies'),
(3, 'Lover');

CREATE TABLE Songs (
    SongID INT PRIMARY KEY,
    SongTitle VARCHAR(50),
    Genre VARCHAR(30),
    ArtistID INT,
    AlbumID INT
);
INSERT INTO Songs VALUES
(1, 'Hello', 'Pop', 1, 1),
(2, 'Someone Like You', 'Pop', 1, 1),
(3, 'Tum Hi Ho', 'Romantic', 2, 2),
(4, 'Love Story', 'Pop', 3, 3);

--Queries:-
-- WHERE genre = 'Pop'. 
select * from Songs where Genre='pop'
--LIKE → find artists starting with 'A'. 
select * from Artists where ArtistName like 'A%'
-- JOIN → songs with artist details. 
select * from songs as son
join Artists as art
on son.ArtistID=art.ArtistID
--GROUP BY album → number of songs per album. 
select AlbumName,count(*)noofsong from Albums 
group by AlbumName

--13. Online Learning Database
create database onlinelearning
CREATE TABLE Students (
    StudentID INT PRIMARY KEY,
    StudentName VARCHAR(50)
);
INSERT INTO Students VALUES
(1, 'Rohan Gupta'),
(2, 'Sneha Patel'),
(3, 'Ankit Mehta');

CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50)
);
INSERT INTO Courses VALUES
(1, 'Data Science'),
(2, 'SQL Fundamentals'),
(3, 'Python Programming');

CREATE TABLE Enrollments (
    EnrollmentID INT PRIMARY KEY,
    StudentID INT,
    CourseID INT
);

INSERT INTO Enrollments VALUES
(1, 1, 1),
(2, 1, 2),
(3, 2, 3);

--Queries:-
--- WHERE → students in a specific course. 
select * from students as stu
left join Enrollments as enr
on stu.StudentID=enr.EnrollmentID
right join Courses as cour
on enr.CourseID=cour.CourseID
where cour.CourseName='data science'
--INNER JOIN → student-course mapping. 
select cou.CourseName,count(*)as totalenrollment from Courses as cou
join Enrollments as enr
on cou.CourseID=enr.CourseID
group by cou.CourseName
--LEFT JOIN → students without enrollment.
select * from Students as stud
left join Enrollments as enr
on stud.StudentID=enr.StudentID
where enr.EnrollmentID is null
-- GROUP BY → total enrollments per course. 
select cou.CourseName,count(*) as totalenrollment from Courses as cou
inner join Enrollments as enr
on cou.CourseID=enr.EnrollmentID
group by CourseName

--14.Hotel Reservation Database
create database hotelreservation

CREATE TABLE Guests (
  guest_id INT PRIMARY KEY,
  guest_name VARCHAR(50),
  contact_no VARCHAR(15)
);
INSERT INTO Guests VALUES
(1, 'Riya Shah', '9876543210'),
(2, 'Aman Patel', '9123456780'),
(3, 'Neha Verma', '9988776655')

CREATE TABLE Rooms (
  room_id INT PRIMARY KEY,
  room_type VARCHAR(30),
  price DECIMAL(10,2),
  status VARCHAR(20)
);

INSERT INTO Rooms VALUES
(101, 'Deluxe', 4000, 'Booked'),
(102, 'Standard', 2500, 'Available'),
(103, 'Deluxe', 4200, 'Available'),
(104, 'Suite', 6000, 'Booked')

CREATE TABLE Bookings (
  booking_id INT PRIMARY KEY,
  guest_id INT,
  room_id INT,
  check_in DATE,
  check_out DATE,
  FOREIGN KEY (guest_id) REFERENCES Guests(guest_id),
  FOREIGN KEY (room_id) REFERENCES Rooms(room_id)
)
INSERT INTO Bookings VALUES
(201, 1, 101, '2025-11-01', '2025-11-05'),
(202, 2, 104, '2025-11-03', '2025-11-06')

--Queries:-
-- WHERE room_type = 'Deluxe'. 
select * from Rooms where room_type='Deluxe'
-- ORDER BY price.
select * from Rooms order by price
-- JOIN → guests with bookings. 
select * from Guests as gue
inner join Bookings as bk
on gue.guest_id=bk.guest_id
--OUTER JOIN → rooms not booked.
select * from rooms as room
left join Bookings as book
on room.room_id=book.room_id
where booking_id is null

--15.Sports Tournament Database
create database sportstournament
CREATE TABLE Teams (
  team_id INT PRIMARY KEY,
  team_name VARCHAR(50)
);
INSERT INTO Teams VALUES
(1, 'Warriors'),
(2, 'Titans'),
(3, 'Strikers')

CREATE TABLE Players (
  player_id INT PRIMARY KEY,
  player_name VARCHAR(50),
  team_id INT,
  FOREIGN KEY (team_id) REFERENCES Teams(team_id)
);
INSERT INTO Players VALUES
(101, 'Raj Mehta', 1),
(102, 'Karan Singh', 1),
(103, 'Arjun Yadav', 2),
(104, 'Vivek Rana', 3)

CREATE TABLE Matches (
  match_id INT PRIMARY KEY,
  team1_id INT,
  team2_id INT,
  match_date DATE,
  FOREIGN KEY (team1_id) REFERENCES Teams(team_id),
  FOREIGN KEY (team2_id) REFERENCES Teams(team_id)
)
INSERT INTO Matches VALUES
(201, 1, 2, '2025-10-20'),
(202, 2, 3, '2025-10-22'),
(203, 1, 3, '2025-10-25')

CREATE TABLE Scores (
  score_id INT PRIMARY KEY,
  match_id INT,
  player_id INT,
  goals INT,
  FOREIGN KEY (match_id) REFERENCES Matches(match_id),
  FOREIGN KEY (player_id) REFERENCES Players(player_id)
)
INSERT INTO Scores VALUES
(301, 201, 101, 2),
(302, 201, 102, 1),
(303, 202, 103, 3),
(304, 203, 104, 2),
(305, 203, 101, 2)

--Queries:-
-- WHERE → matches played by a specific team.
select * from Teams where team_name='titans'
-- JOIN → players with team details. 
select * from Players as play
inner join teams as tem
on play.team_id=tem.team_id
-- GROUP BY → total goals by each player. 
select pla.player_name,count(*) as totalgoals from Players as pla
inner join Scores as sco
on pla.player_id=sco.player_id
group by pla.player_name
-- Handle duplicates in scores.
select DISTINCT match_id,player_id,goals from Scores
CREATE DATABASE Academy

CREATE TABLE Groups(
	Id int identity(1,1) PRIMARY KEY not null,
	[Name] nvarchar(10) not null unique,
	Rating int not null,
	[Year] int not null,
	CONSTRAINT Groups_Year_In_Diap_From_1_To_5 CHECK (Groups.[Year] >=1 AND Groups.[Year] <= 5),
	CONSTRAINT Groups_Rating_In_Diap_From_0_To_5 CHECK (Groups.Rating >=0 AND Groups.Rating <= 5),

	CONSTRAINT Groups_name_not_empty CHECK (Groups.[name] not like '/\n\n/g'),
);

CREATE TABLE Departments(
	Id int identity(1,1) PRIMARY KEY not null,
	Financing Money not null DEFAULT 0,
	[Name] nvarchar(100) not null unique,
	CONSTRAINT  Departments_Financing_Not_Less_Than_0 CHECK (Departments.Financing > 0),

	CONSTRAINT Departments_name_not_empty CHECK (Departments.[name] not like '/\n\n/g'),
);

CREATE TABLE Faculties(
	Id int identity(1,1) PRIMARY KEY not null,
	[Name] nvarchar(100) not null unique,
	CONSTRAINT Faculties_name_not_empty CHECK (Faculties.[name] not like '/\n\n/g'),
);

CREATE TABLE Teachers(
	Id int identity(1,1) PRIMARY KEY not null,
	EmploymentDate Date not null,
	[Name] nvarchar(max) not null,
	Surname nvarchar(max) not null,
	Premium Money not null DEFAULT 0,
	Salary Money not null,

	CONSTRAINT Teachers_name_not_empty CHECK (Teachers.[name] not like '/\n\n/g'),
	CONSTRAINT Teachers_Surname_not_empty CHECK (Teachers.Surname not like '/\n\n/g'),
	CONSTRAINT Teachers_Salary_CHK CHECK (Teachers.Salary > 0),
	CONSTRAINT Teachers_Premium_CHK CHECK (Teachers.Premium >= 0),
	CONSTRAINT Teachers_EmploymentDate_CHK CHECK (Teachers.EmploymentDate >= '1990.01.01'),
);
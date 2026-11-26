CREATE DATABASE movie;
GO
USE movie;
GO

CREATE TABLE actor (
    act_id     INT PRIMARY KEY,
    act_fname  CHAR(20),
    act_lname  CHAR(20),
    act_gender CHAR(1)
);

CREATE TABLE director (
    dir_id    INT PRIMARY KEY,
    dir_fname CHAR(20),
    dir_lname CHAR(20)
);

CREATE TABLE genres (
    gen_id    INT PRIMARY KEY,
    gen_title CHAR(20)
);

CREATE TABLE reviewer (
    rev_id   INT PRIMARY KEY,
    rev_name CHAR(30)
);

CREATE TABLE movie (
    mov_id          INT PRIMARY KEY,
    mov_title       CHAR(50),
    mov_year        INT,
    mov_time        INT,
    mov_lang        CHAR(50),
    mov_dt_rel      DATE,
    mov_rel_country CHAR(5)
);

CREATE TABLE movie_cast (
    act_id INT,
    mov_id INT,
    role   CHAR(30),
    PRIMARY KEY (act_id, mov_id),
    FOREIGN KEY (act_id) REFERENCES actor(act_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id)
);

CREATE TABLE movie_direction (
    dir_id INT,
    mov_id INT,
    PRIMARY KEY (dir_id, mov_id),
    FOREIGN KEY (dir_id) REFERENCES director(dir_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id)
);

CREATE TABLE movie_genres (
    mov_id INT,
    gen_id INT,
    PRIMARY KEY (mov_id, gen_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id),
    FOREIGN KEY (gen_id) REFERENCES genres(gen_id)
);

CREATE TABLE rating (
    mov_id        INT,
    rev_id        INT,
    rev_stars     INT,
    num_o_ratings INT,
    PRIMARY KEY (mov_id, rev_id),
    FOREIGN KEY (mov_id) REFERENCES movie(mov_id),
    FOREIGN KEY (rev_id) REFERENCES reviewer(rev_id)
);
GO

-- Employees
CREATE TABLE Employees (
    ID     INT,
    Name   VARCHAR(50),
    Salary DECIMAL(10, 2),
    PRIMARY KEY (ID)
);

ALTER TABLE Employees ADD Department VARCHAR(50);
ALTER TABLE Employees DROP COLUMN Salary;
EXEC sp_rename 'Employees.Department', 'DeptName', 'COLUMN';
GO

CREATE TABLE Projects (
    ProjectID   INT,
    ProjectName VARCHAR(50),
    PRIMARY KEY (ProjectID)
);

ALTER TABLE Employees
ADD CONSTRAINT FK_Employees_Projects
FOREIGN KEY (ID) REFERENCES Projects(ProjectID);

ALTER TABLE Employees DROP CONSTRAINT FK_Employees_Projects;

ALTER TABLE Employees
ADD CONSTRAINT UQ_Employees_Name UNIQUE (Name);
GO

-- Customers
CREATE TABLE Customers (
    CustomerID INT,
    FirstName  VARCHAR(50),
    LastName   VARCHAR(50),
    Email      VARCHAR(100),
    Status     VARCHAR(20),
    PRIMARY KEY (CustomerID)
);

ALTER TABLE Customers
ADD CONSTRAINT UQ_Customers_Name UNIQUE (FirstName, LastName);

ALTER TABLE Customers
ADD CONSTRAINT DF_Customers_Status DEFAULT 'Active' FOR Status;
GO

-- Orders
CREATE TABLE Orders (
    OrderID     INT,
    CustomerID  INT,
    OrderDate   DATETIME,
    TotalAmount DECIMAL(10, 2),
    PRIMARY KEY (OrderID)
);

ALTER TABLE Orders
ADD CONSTRAINT CK_Orders_TotalAmount CHECK (TotalAmount > 0);
GO

CREATE SCHEMA Sales;
GO

ALTER SCHEMA Sales TRANSFER dbo.Orders;
EXEC sp_rename 'Sales.Orders', 'SalesOrders';
GO

ALTER TABLE Employees ADD Salary DECIMAL(10, 2);
GO

-- Queries
SELECT * FROM Employees;

SELECT Name FROM Employees;

SELECT DISTINCT DeptName FROM Employees;

SELECT TOP 5 * FROM Employees;

SELECT * FROM Employees
ORDER BY Salary DESC;

SELECT * FROM Employees
ORDER BY Salary
OFFSET 2 ROWS FETCH NEXT 10 ROWS ONLY;

SELECT AVG(Salary) AS AverageSalary
FROM Employees;

SELECT MAX(Salary) AS MaxSalary,
       MIN(Salary) AS MinSalary
FROM Employees;

SELECT TOP 3 Salary
FROM Employees
ORDER BY Salary DESC;

SELECT * FROM Employees
ORDER BY Name ASC;

SELECT * FROM Employees
ORDER BY Salary DESC
OFFSET 1 ROWS FETCH NEXT 5 ROWS ONLY;

SELECT SUM(Salary) AS TheSum
FROM Employees;

SELECT * FROM Employees
WHERE Salary BETWEEN 40000 AND 60000
ORDER BY Salary ASC;
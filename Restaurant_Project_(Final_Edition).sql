--create database Restaurant_Project;
-- Member 1: Ziad Mohamed
-- Member 1: Customer, Phone, Tables, Reservation

CREATE TABLE Customer (
    Customer_ID      INT           NOT NULL,
    Name    VARCHAR(100)  NOT NULL,
    Email   VARCHAR(100),
    Street  VARCHAR(100),
    Country VARCHAR(50),
    City    VARCHAR(50),
    CONSTRAINT PK_Customer PRIMARY KEY (Customer_ID)
);

CREATE TABLE Phone (
    Customer_ID INT         NOT NULL,
    Phone       VARCHAR(20) NOT NULL,
    CONSTRAINT PK_Phone PRIMARY KEY (Customer_ID, Phone)
);

CREATE TABLE [Tables] (
    Table_ID INT NOT NULL,
    Table_Number INT NOT NULL,
    Capacity INT NOT NULL,
    Status VARCHAR(20),
    CONSTRAINT PK_Tables PRIMARY KEY (Table_ID)
);

CREATE TABLE Reservation (
    Table_ID      INT  NOT NULL,
    Customer_ID   INT  NOT NULL,
    [Date]        DATE NOT NULL,
    [Time]        TIME NOT NULL,
    Num_of_Guests INT,
    CONSTRAINT PK_Reservation PRIMARY KEY (Table_ID, Customer_ID, [Date], [Time])
);

ALTER TABLE Phone
ADD CONSTRAINT FK_Phone_Customer
FOREIGN KEY (Customer_ID)
REFERENCES Customer(Customer_ID);

ALTER TABLE Reservation
ADD CONSTRAINT FK_Reservation_Tables
FOREIGN KEY (Table_ID)
REFERENCES [Tables](Table_ID);

ALTER TABLE Reservation
ADD CONSTRAINT FK_Reservation_Customer
FOREIGN KEY (Customer_ID)
REFERENCES Customer(Customer_ID);

-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
-- Member 2: Khaled Mohamed
-- Tables: Orders , Order_Details , Payment , Delivery
create table Orders (
	Order_ID int primary key identity(1,1),
	Order_time time NOT NULL ,
	Order_date date NOT NULL ,
	Order_statue varchar(30) NOT NULL,
	Customer_ID int NOT NULL,/*(fk)*/
	Employee_ID int NOT NULL/*(fk)*/

);

create table Order_Details (
	Order_ID INT NOT NULL,/*(fk)*/
	Menu_ID INT NOT NULL,/*(fk)*/
	Quantity int NOT NULL check(Quantity > 0)
); 
ALTER TABLE Order_Details
ADD CONSTRAINT PK_Order_Details
PRIMARY KEY (Order_ID, Menu_ID);

create table Payment (
	Payment_ID int primary key identity(1,1), 
	Method varchar(30) NOT NULL, 
	Payment_date date NOT NULL, 
	Amount DECIMAL(10,2) NOT NULL CHECK (amount >= 0), 
	Order_ID INT NOT NULL, /*fk*/
	Constraint UQ_Payment_Order unique(order_ID) 
);

create table Delivery(
	Order_ID int primary key ,
	City varchar(100) NOT NULL,
	Street varchar(100) NOT NULL,
	Statue varchar(30) NOT NULL,
	delivary_time time NOT NULL
);

ALTER table Orders 
ADD CONSTRAINT fk_customer_ID 
FOREIGN KEY (Customer_ID)
REFERENCES Customer(Customer_ID) ; 

ALTER table Orders 
ADD CONSTRAINT fk_employee_ID 
FOREIGN KEY (Employee_ID)
REFERENCES Employee(Employee_ID) ;

ALTER table Order_Details 
ADD CONSTRAINT fk_Order_Details_ID 
FOREIGN KEY (Order_ID)
REFERENCES Orders(Order_ID) ;

ALTER table Order_Details 
ADD CONSTRAINT fk_Order_Details_ID2 
FOREIGN KEY (Menu_ID)
REFERENCES Menu(Menu_ID) ;

ALTER table Payment 
ADD CONSTRAINT fk_Payment
FOREIGN KEY (Order_ID)
REFERENCES Orders(Order_ID) ;

ALTER table Delivery 
ADD CONSTRAINT fk_Delivery
FOREIGN KEY (Order_ID)
REFERENCES Orders(Order_ID) ;



-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
-- Member 3: Yousef Mahmoud
-- Tables: Category, Menu, Promotion, Promotion_Menu

/****** Object:  Table [dbo].[Category]    Script Date: 12/7/2026 11:21:25 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Category](
	[Category_ID] [int] IDENTITY(1,1) NOT NULL,
	[Category_Name] [varchar](100) NOT NULL,
	[Description] [varchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[Category_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Menu]    Script Date: 12/7/2026 11:21:25 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Menu](
	[Menu_ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [varchar](100) NOT NULL,
	[Price] [decimal](10, 2) NOT NULL,
	[Description] [varchar](255) NULL,
	[Categ_ID] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[Menu_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[Promotion]    Script Date: 12/7/2026 11:21:25 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Promotion](
	[Promotion_ID] [int] IDENTITY(1,1) NOT NULL,
	[Name] [varchar](100) NOT NULL,
	[Start_Date] [date] NULL,
	[End_Date] [date] NULL,
	[Discount_Percentage] [decimal](5, 2) NULL,
	[Description] [varchar](255) NULL,
    [Order_ID] INT NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Promotion_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE Promotion
ADD CONSTRAINT UQ_Promotion_Order
UNIQUE (Order_ID);
/****** Object:  Table [dbo].[Promotion_Menu]    Script Date: 12/7/2026 11:21:25 PM ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[Promotion_Menu](
	[Menu_ID] [int] NOT NULL,
	[Promotion_ID] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Menu_ID] ASC,
	[Promotion_ID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[Menu]  WITH CHECK ADD FOREIGN KEY([Categ_ID])
REFERENCES [dbo].[Category] ([Category_ID])
GO
ALTER TABLE [dbo].[Promotion_Menu]  WITH CHECK ADD FOREIGN KEY([Menu_ID])
REFERENCES [dbo].[Menu] ([Menu_ID])
GO
ALTER TABLE [dbo].[Promotion_Menu]  WITH CHECK ADD FOREIGN KEY([Promotion_ID])
REFERENCES [dbo].[Promotion] ([Promotion_ID])
GO

ALTER TABLE Promotion
ADD CONSTRAINT FK_Promotion_Orders
FOREIGN KEY (Order_ID)
REFERENCES Orders(Order_ID);
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
-- Member 5 tables : Khaled Mahmoud
create table Employee (
    Employee_ID int primary key,
    Name varchar(100) not null,
    Position varchar(100),
    Salary decimal(10, 2),
    Phone varchar(20)
);

create table Item (
    Item_ID int primary key,
    Description varchar(255),
    Availability bit,
    Menu_ID int,
    FOREIGN KEY (Menu_ID) REFERENCES Menu(Menu_ID)
);

create table Meal (
    Meal_ID int primary key,
    Meal_Size varchar(50),
    Description varchar(255),
    Employee_ID int,
    Menu_ID int,
    Availability bit,
    FOREIGN KEY (Employee_ID) references Employee(Employee_ID),
    FOREIGN KEY (Menu_ID) REFERENCES Menu(Menu_ID)
);

create table Item_Meal (
    Item_ID int,
    Meal_ID int,
    primary key (Item_ID, Meal_ID),
    foreign key (Item_ID) references Item(Item_ID),
    foreign key (Meal_ID) references Meal(Meal_ID)
);

-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
--member 5 tables : ziad Shrief
-- Tables: Ingredient, Supplier, Shift, Ingredient_Supplier, Menu_Ingredient
create table Ingredient(
Ingredient_ID int identity primary key ,
Ingredient_Name varchar(100) not null ,
Ingredient_Unit varchar(50) not null ,
Ingredient_Quantity_In_Stock decimal (10,2) not null default 0 
);

create table Supplier(
Supplier_ID int identity primary key , 
Supplier_City varchar(50)  ,
Supplier_Street varchar(100) ,
Supplier_Name varchar(100) not null,
Supplier_phone varchar(20) 
);

create table [Shift](
Shift_Date date not null,
Shift_Start_Time time not null ,
Shift_End_Time time not null ,
Employee_ID int not null ,
primary key ( Employee_ID , Shift_Date , Shift_Start_Time ) 
);

create table Ingredient_Supplier (
IS_Ingredient_ID int not null ,
IS_Supplier_ID int not null , 
primary key ( IS_Ingredient_ID , IS_Supplier_ID )
);

create table Menu_Ingredient(
MI_Menu_ID int not null,
MI_Ingredient_ID int not null ,
Quantity_Required decimal(10,2) not null ,
primary key ( MI_Menu_ID , MI_Ingredient_ID )
);

ALTER TABLE [Shift]
ADD CONSTRAINT FK_Shift_Employee
FOREIGN KEY (Employee_ID)
REFERENCES Employee(Employee_ID);

ALTER TABLE Ingredient_Supplier
ADD CONSTRAINT FK_IS_Ingredient
FOREIGN KEY (IS_Ingredient_ID)
REFERENCES Ingredient(Ingredient_ID);

ALTER TABLE Ingredient_Supplier
ADD CONSTRAINT FK_IS_Supplier
FOREIGN KEY (IS_Supplier_ID)
REFERENCES Supplier(Supplier_ID);

ALTER TABLE Menu_Ingredient
ADD CONSTRAINT FK_MI_Menu
FOREIGN KEY (MI_Menu_ID)
REFERENCES Menu(Menu_ID);

ALTER TABLE Menu_Ingredient
ADD CONSTRAINT FK_MI_Ingredient
FOREIGN KEY (MI_Ingredient_ID)
REFERENCES Ingredient(Ingredient_ID);

-- Customer
INSERT INTO Customer (Customer_ID, Name, Email, Street, Country, City) VALUES
(1, 'Ahmed Hassan', 'ahmed.hassan@email.com', '15 Nile Street', 'Egypt', 'Cairo'),
(2, 'Sara Mohamed', 'sara.m@email.com', '22 Tahrir Square', 'Egypt', 'Giza'),
(3, 'Omar Khaled', 'omar.k@email.com', '8 Corniche Road', 'Egypt', 'Alexandria'),
(4, 'Nour El-Din', 'nour.eldin@email.com', '45 Zamalek Street', 'Egypt', 'Cairo'),
(5, 'Layla Ibrahim', 'layla.i@email.com', '12 Maadi Corniche', 'Egypt', 'Cairo');

-- Phone
INSERT INTO Phone (Customer_ID, Phone) VALUES
(1, '01012345678'),
(1, '01198765432'),
(2, '01234567890'),
(3, '01555512345'),
(4, '01099887766'),
(5, '01122334455');

-- Tables
INSERT INTO [Tables] (Table_ID, Table_Number, Capacity, Status) VALUES
(1, 1, 2, 'Available'),
(2, 2, 4, 'Available'),
(3, 3, 4, 'Occupied'),
(4, 4, 6, 'Available'),
(5, 5, 8, 'Reserved'),
(6, 6, 2, 'Available');

-- Reservation
INSERT INTO Reservation (Table_ID, Customer_ID, [Date], [Time], Num_of_Guests) VALUES
(5, 1, '2026-12-20', '19:00:00', 6),
(2, 3, '2026-12-18', '20:30:00', 3),
(4, 2, '2026-12-22', '18:00:00', 5),
(1, 5, '2026-12-19', '21:00:00', 2);

--=======================================================
-- ====================== MEMBER 3 ======================

-- Category
SET IDENTITY_INSERT Category ON;
INSERT INTO Category (Category_ID, Category_Name, Description) VALUES
(1, 'Appetizers', 'Starters and small dishes'),
(2, 'Main Courses', 'Main dishes and entrees'),
(3, 'Desserts', 'Sweet dishes and ice cream'),
(4, 'Drinks', 'Hot and cold beverages'),
(5, 'Salads', 'Fresh and healthy salads');
SET IDENTITY_INSERT Category OFF;

-- Menu
SET IDENTITY_INSERT Menu ON;
INSERT INTO Menu (Menu_ID, Name, Price, Description, Categ_ID) VALUES
(1, 'Caesar Salad', 85.00, 'Classic Caesar with chicken', 5),
(2, 'Grilled Chicken', 160.00, 'Marinated grilled chicken breast', 2),
(3, 'Beef Steak', 220.00, 'Premium beef steak with sauce', 2),
(4, 'Chocolate Cake', 70.00, 'Rich chocolate layer cake', 3),
(5, 'Fresh Orange Juice', 35.00, 'Freshly squeezed orange juice', 4),
(6, 'French Fries', 45.00, 'Crispy golden fries', 1),
(7, 'Pasta Alfredo', 130.00, 'Creamy Alfredo pasta', 2),
(8, 'Mango Smoothie', 50.00, 'Fresh mango smoothie', 4);
SET IDENTITY_INSERT Menu OFF;

-- Promotion
SET IDENTITY_INSERT Promotion ON;
INSERT INTO Promotion (Promotion_ID, Name, Start_Date, End_Date, Discount_Percentage, Description, Order_ID) VALUES
(1, 'Weekend Special', '2026-12-12', '2026-12-14', 15.00, '15% off on weekends', 1),
(2, 'Lunch Offer', '2026-12-10', '2026-12-20', 10.00, '10% discount on lunch orders', 2);
SET IDENTITY_INSERT Promotion OFF;
-- Promotion_Menu
INSERT INTO Promotion_Menu (Menu_ID, Promotion_ID) VALUES
(2, 1),
(3, 1),
(1, 2),
(7, 2);

--=======================================================
-- ====================== MEMBER 4 ======================

-- Employee
INSERT INTO Employee (Employee_ID, Name, Position, Salary, Phone) VALUES
(1, 'Mahmoud Ali', 'Chef', 8500.00, '01011112222'),
(2, 'Fatma Said', 'Waiter', 4500.00, '01122223333'),
(3, 'Youssef Ibrahim', 'Manager', 12000.00, '01233334444'),
(4, 'Mona Hassan', 'Waiter', 4200.00, '01544445555'),
(5, 'Karim Nabil', 'Sous Chef', 7000.00, '01055556666');

-- Item
INSERT INTO Item (Item_ID, Description, Availability, Menu_ID) VALUES
(1, 'Chicken Breast Piece', 1, 2),
(2, 'Beef Slice', 1, 3),
(3, 'Pasta Portion', 1, 7),
(4, 'Salad Mix', 1, 1),
(5, 'Fries Portion', 1, 6),
(6, 'Cake Slice', 1, 4);

-- Meal
INSERT INTO Meal (Meal_ID, Meal_Size, Description, Employee_ID, Menu_ID, Availability) VALUES
(1, 'Regular', 'Grilled Chicken Combo', 1, 2, 1),
(2, 'Large', 'Steak Dinner', 5, 3, 1),
(3, 'Regular', 'Pasta Meal', 1, 7, 1),
(4, 'Small', 'Kids Meal', 5, 2, 1);

-- Item_Meal
INSERT INTO Item_Meal (Item_ID, Meal_ID) VALUES
(1, 1),
(5, 1),
(2, 2),
(5, 2),
(3, 3),
(1, 4),
(5, 4);

--=======================================================
-- ====================== MEMBER 5 ======================

-- Ingredient
SET IDENTITY_INSERT Ingredient ON;
INSERT INTO Ingredient (Ingredient_ID, Ingredient_Name, Ingredient_Unit, Ingredient_Quantity_In_Stock) VALUES
(1, 'Chicken Breast', 'kg', 25.00),
(2, 'Beef', 'kg', 18.50),
(3, 'Pasta', 'kg', 40.00),
(4, 'Lettuce', 'kg', 12.00),
(5, 'Potato', 'kg', 50.00),
(6, 'Chocolate', 'kg', 8.00),
(7, 'Orange', 'kg', 30.00),
(8, 'Cream', 'liter', 15.00);
SET IDENTITY_INSERT Ingredient OFF;
select * from Ingredient;

-- Supplier
SET IDENTITY_INSERT Supplier ON;
INSERT INTO Supplier (Supplier_ID, Supplier_City, Supplier_Street, Supplier_Name, Supplier_phone) VALUES
(1, 'Cairo', 'Industrial Zone A', 'Fresh Foods Co.', '0223456789'),
(2, 'Giza', 'Market Street 12', 'Green Valley Supplies', '0234567890'),
(3, 'Alexandria', 'Port Road', 'Ocean Fresh Ltd.', '0345678901');
SET IDENTITY_INSERT Supplier OFF;


-- Shift
INSERT INTO [Shift] (Employee_ID, Shift_Date, Shift_Start_Time, Shift_End_Time) VALUES
(1, '2026-12-14', '08:00:00', '16:00:00'),
(2, '2026-12-14', '16:00:00', '00:00:00'),
(3, '2026-12-14', '09:00:00', '17:00:00'),
(4, '2026-12-14', '12:00:00', '20:00:00'),
(5, '2026-12-14', '08:00:00', '16:00:00'),
(1, '2026-12-15', '08:00:00', '16:00:00'),
(2, '2026-12-15', '16:00:00', '00:00:00');

-- Ingredient_Supplier
INSERT INTO Ingredient_Supplier (IS_Ingredient_ID, IS_Supplier_ID) VALUES
(1, 1),
(2, 1),
(3, 2),
(4, 2),
(5, 2),
(6, 3),
(7, 3),
(8, 1);

-- Menu_Ingredient
INSERT INTO Menu_Ingredient (MI_Menu_ID, MI_Ingredient_ID, Quantity_Required) VALUES
(1, 4, 0.20),   -- Caesar Salad needs lettuce
(2, 1, 0.35),   -- Grilled Chicken
(3, 2, 0.40),   -- Beef Steak
(4, 6, 0.15),   -- Chocolate Cake
(5, 7, 0.30),   -- Orange Juice
(6, 5, 0.25),   -- French Fries
(7, 3, 0.20),   -- Pasta Alfredo
(7, 8, 0.10);   -- Pasta Alfredo needs cream

select * from Menu_Ingredient

--=======================================================
-- ====================== MEMBER 2 ======================

-- Orders
SET IDENTITY_INSERT Orders ON;

INSERT INTO Orders
    (Order_ID, Order_time, Order_date, Order_statue, Customer_ID, Employee_ID)
VALUES
    (1, '13:15:00', '2026-12-14', 'Completed', 1, 2),
    (2, '19:40:00', '2026-12-13', 'Completed', 2, 4),
    (3, '20:10:00', '2026-12-14', 'Preparing', 3, 2),
    (4, '12:30:00', '2026-12-14', 'Completed', 4, 4),
    (5, '18:50:00', '2026-12-14', 'Pending', 5, 2);

SET IDENTITY_INSERT Orders OFF;


-- Order_Details
INSERT INTO Order_Details (Order_ID, Menu_ID, Quantity) VALUES
(1, 2, 2),   -- 2x Grilled Chicken
(1, 6, 1),   -- 1x French Fries
(1, 5, 2),   -- 2x Orange Juice
(2, 3, 1),   -- 1x Beef Steak
(2, 4, 1),   -- 1x Chocolate Cake
(3, 7, 2),   -- 2x Pasta Alfredo
(3, 1, 1),   -- 1x Caesar Salad
(4, 2, 1),
(4, 8, 1),
(5, 3, 2),
(5, 6, 2);

-- Payment
SET IDENTITY_INSERT Payment ON;

INSERT INTO Payment (Payment_ID, Method, Payment_date, Amount, Order_ID) VALUES
(1, 'Credit Card', '2026-12-14', 405.00, 1),
(2, 'Cash', '2026-12-13', 290.00, 2),
(3, 'Mobile Wallet', '2026-12-14', 345.00, 3),
(4, 'Credit Card', '2026-12-14', 210.00, 4),
(5, 'Cash', '2026-12-14', 530.00, 5);
SET IDENTITY_INSERT Payment OFF;


-- Delivery
INSERT INTO Delivery (Order_ID, City, Street,Statue , delivary_time) VALUES
(1, 'Cairo', '15 Nile Street', 'Delivered', '14:05:00'),
(2, 'Giza', '22 Tahrir Square', 'Delivered', '20:25:00'),
(3, 'Alexandria', '8 Corniche Road', 'On the Way', '20:45:00'),
(5, 'Cairo', '12 Maadi Corniche', 'Preparing', '19:15:00');





use [Restaurant_Project_(Final_Edition)];
go;


-- pending orders
SELECT
o.Order_ID,
o.Order_date,
o.Order_time,
o.Order_statue,
c.Name AS Customer_Name,
e.Name AS Employee_Name
from Orders o
INNER JOIN Customer c ON o.Customer_ID = c.Customer_ID
INNER JOIN Employee e ON o.Employee_ID = e.Employee_ID
WHERE o.Order_statue = 'Pending'
ORDER BY o.Order_date DESC;


-- top 5 customers for higher buying
SELECT TOP 5
o.Order_ID,
c.Name AS Customer_Name,
SUM(od.Quantity * m.Price) AS Order_Total
FROM Orders o
INNER JOIN Customer c ON o.Customer_ID = c.Customer_ID
INNER JOIN Order_Details od ON o.Order_ID = od.Order_ID
INNER JOIN Menu m ON od.Menu_ID = m.Menu_ID
GROUP BY o.Order_ID, c.Name
ORDER BY Order_Total DESC;

-- Top 5 Best-Selling Menu Items by Quantity 
SELECT TOP 5 m.Menu_ID,
m.Name AS Menu_Item, 
SUM(od.Quantity) AS Total_Quantity_Sold 
FROM Menu m 
INNER JOIN Order_Details od 
ON m.Menu_ID = od.Menu_ID 
GROUP BY m.Menu_ID, m.Name 
ORDER BY Total_Quantity_Sold DESC;

-- Menu Items Starting with C and Priced Between 50 and 150
DECLARE @MinPrice DECIMAL(10,2) = 50;
DECLARE @MaxPrice DECIMAL(10,2) = 150;
SELECT
Menu_ID,
UPPER(Name) AS Menu_Item,
Price
FROM Menu
WHERE Price BETWEEN @MinPrice AND @MaxPrice
AND UPPER(Name) LIKE 'C%'
ORDER BY Price;

-- Ingredients Running Low in Stock
SELECT
Ingredient_ID,
Ingredient_Name,
Ingredient_Quantity_In_Stock,
Ingredient_Unit
FROM Ingredient
WHERE ISNULL(Ingredient_Quantity_In_Stock, 0) <= 5
ORDER BY Ingredient_Quantity_In_Stock ASC;

-- Suppliers Providing More Than One Ingredient
SELECT
s.Supplier_ID,
s.Supplier_Name,
COUNT(DISTINCT ins.IS_Ingredient_ID) AS Ingredients_Count
FROM Supplier s
INNER JOIN Ingredient_Supplier ins
ON s.Supplier_ID = ins.IS_Supplier_ID
GROUP BY s.Supplier_ID, s.Supplier_Name
HAVING COUNT(DISTINCT ins.IS_Ingredient_ID) > 1
ORDER BY Ingredients_Count DESC;

-- Payments Summary by Payment Method
SELECT
Method,
COUNT(*) AS Payments_Count,
SUM(Amount) AS Total_Amount,
ROUND(AVG(Amount), 2) AS Average_Amount
FROM Payment
GROUP BY Method
ORDER BY Total_Amount DESC;

-- Upcoming Reservations with Table and Customer Details
SELECT
r.Customer_ID,
c.Name AS Customer_Name,
r.Table_ID,
t.Table_Number,
r.Num_of_Guests,
r.[Date],
r.[Time]
FROM Reservation r
INNER JOIN Customer c ON r.Customer_ID = c.Customer_ID
INNER JOIN [Tables] t ON r.Table_ID = t.Table_ID
WHERE r.[Date] >= CAST(GETDATE() AS DATE)
ORDER BY r.[Date], r.[Time];

-- Available Tables Suitable for a Given Number of Guests
DECLARE @Guests INT = 4;
SELECT TOP 5
Table_ID,
Table_Number,
Capacity,
Status
FROM [Tables]
WHERE Status = 'Available'
AND Capacity >= @Guests
ORDER BY Capacity ASC;

-- Number of Orders per Employee (Including Employees with No Orders)
SELECT
e.Employee_ID,
e.Name AS Employee_Name,
COUNT(o.Order_ID) AS Orders_Count
FROM Employee e
LEFT JOIN Orders o ON e.Employee_ID = o.Employee_ID
GROUP BY e.Employee_ID, e.Name
ORDER BY Orders_Count DESC;

-- Active Promotions with Discount Greater Than 10%
SELECT
	Promotion_ID,
	Name AS Promotion_Name,
	Discount_Percentage,
	Start_Date,
	End_Date
FROM Promotion
WHERE CAST(GETDATE() AS DATE) BETWEEN Start_Date AND End_Date
AND Discount_Percentage > 10
ORDER BY Discount_Percentage DESC;

--  Menu Items Priced Above the Average Menu Price
SELECT
Menu_ID,
Name,
Price
FROM Menu
WHERE Price > (
SELECT AVG(Price)
FROM Menu
)
ORDER BY Price DESC;

-- Customers Who Have Never Placed an Order
SELECT
c.Customer_ID,
c.Name,
c.Email
FROM Customer c
LEFT JOIN Orders o ON c.Customer_ID = o.Customer_ID
WHERE o.Order_ID IS NULL;

-- Monthly Sales Report (Orders Count and Revenue)
SELECT
    YEAR(o.Order_date)  AS Sales_Year,
    MONTH(o.Order_date) AS Sales_Month,
    COUNT(DISTINCT o.Order_ID) AS Orders_Count,
    SUM(od.Quantity * m.Price) AS Monthly_Revenue
FROM Orders o
INNER JOIN Order_Details od ON o.Order_ID = od.Order_ID
INNER JOIN Menu m ON od.Menu_ID = m.Menu_ID
GROUP BY YEAR(o.Order_date), MONTH(o.Order_date)
ORDER BY Sales_Year, Sales_Month;
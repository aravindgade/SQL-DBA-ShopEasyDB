CREATE DATABASE ShopEasyDB;
GO
USE ShopEasyDB;
GO
CREATE TABLE Customers (CustomerID INT PRIMARY KEY IDENTITY(1,1), FirstName VARCHAR(50), LastName VARCHAR(50), Email VARCHAR(100), City VARCHAR(50));
CREATE TABLE Products (ProductID INT PRIMARY KEY IDENTITY(1,1), ProductName VARCHAR(100), Price DECIMAL(10,2), StockQty INT);
CREATE TABLE Orders (OrderID INT PRIMARY KEY IDENTITY(1,1), CustomerID INT FOREIGN KEY REFERENCES Customers(CustomerID), OrderDate DATETIME DEFAULT GETDATE(), TotalAmount DECIMAL(10,2), Status VARCHAR(20));
CREATE TABLE OrderDetails (OrderDetailID INT PRIMARY KEY IDENTITY(1,1), OrderID INT FOREIGN KEY REFERENCES Orders(OrderID), ProductID INT FOREIGN KEY REFERENCES Products(ProductID), Quantity INT, UnitPrice DECIMAL(10,2));
GO
INSERT INTO Customers VALUES ('Aravind','Gade','aravind@gmail.com','Hyderabad'),('Priya','Sharma','priya@gmail.com','Mumbai'),('Rahul','Verma','rahul@gmail.com','Delhi'),('Sneha','Reddy','sneha@gmail.com','Warangal'),('Vikram','Kumar','vikram@gmail.com','Chennai');
INSERT INTO Products VALUES ('Laptop',55000,10),('Mobile',22000,25),('Headphones',2500,50),('Keyboard',1200,40),('Mouse',800,60);
INSERT INTO Orders (CustomerID,TotalAmount,Status) VALUES (1,57500,'Delivered'),(2,22000,'Shipped'),(3,2500,'Pending'),(4,1200,'Delivered'),(5,800,'Delivered');
INSERT INTO OrderDetails VALUES (1,1,1,55000),(2,2,1,22000),(3,3,1,2500),(4,4,1,1200),(5,5,1,800);
GO
CREATE PROCEDURE sp_DailySalesReport AS BEGIN SELECT CAST(OrderDate AS DATE) AS SaleDate, COUNT(OrderID) AS TotalOrders, SUM(TotalAmount) AS TotalSales FROM Orders GROUP BY CAST(OrderDate AS DATE); END;
GO
CREATE VIEW vw_CustomerOrders AS SELECT c.FirstName+' '+c.LastName AS CustomerName, c.City, o.OrderID, o.OrderDate, o.TotalAmount, o.Status FROM Customers c JOIN Orders o ON c.CustomerID=o.CustomerID;
GO
CREATE TRIGGER trg_UpdateStock ON OrderDetails AFTER INSERT AS BEGIN UPDATE p SET p.StockQty = p.StockQty - i.Quantity FROM Products p JOIN inserted i ON p.ProductID=i.ProductID; END;
GO
CREATE NONCLUSTERED INDEX IX_Orders_CustomerID ON Orders(CustomerID);
GO
BACKUP DATABASE ShopEasyDB TO DISK = 'D:\Sql-Server-DBA-Projects\ShopEasyDB_Full.bak' WITH FORMAT, INIT;
GO
EXEC sp_DailySalesReport;
SELECT * FROM vw_CustomerOrders;

use AdventureWorks2022

select JobTitle,count(JobTitle) as number
from HumanResources.Employee 
group by  JobTitle
order by number desc;

SELECT 
    COUNT(*) - COUNT(SalesOrderID) AS Missing_Order_IDs,
    COUNT(*) - COUNT(CustomerID) AS Missing_Customer_IDs,
    COUNT(*) - COUNT(OrderDate) AS Missing_Order_Dates,
    COUNT(*) - COUNT(TotalDue) AS Missing_Total_Revenue
FROM Sales.SalesOrderHeader;


SELECT 
    ProductID, 
    Name, 
    ProductNumber,
    ListPrice 
FROM Production.Product
WHERE ListPrice <= 0 OR ListPrice IS NULL;



SELECT top 10
    DATEPART(YEAR, OrderDate) AS OrderYear,
    DATEPART(MONTH, OrderDate) AS OrderMonth,
    COUNT(SalesOrderID) AS Total_Orders_Count,
    SUM(TotalDue) AS Total_Revenue_Generated
FROM Sales.SalesOrderHeader
GROUP BY DATEPART(YEAR, OrderDate), DATEPART(MONTH, OrderDate)
ORDER BY Total_Revenue_Generated DESC;

SELECT TOP 10
    P.ProductID,
    P.Name AS Product_Name,
    SUM(OD.OrderQty) AS Total_Quantity_Sold,
    SUM(OD.LineTotal) AS Total_Product_Revenue
FROM Sales.SalesOrderHeader AS OH
INNER JOIN Sales.SalesOrderDetail AS OD ON OH.SalesOrderID = OD.SalesOrderID
INNER JOIN Production.Product AS P ON OD.ProductID = P.ProductID
WHERE DATEPART(YEAR, OH.OrderDate) = 2014 
  AND DATEPART(MONTH, OH.OrderDate) = 3
GROUP BY P.ProductID, P.Name
ORDER BY Total_Product_Revenue DESC;



SELECT TOP 10
    Production.Product.ProductID,
    Production.Product.Name AS Product_Name,
    SUM(Sales.SalesOrderDetail.OrderQty) AS Total_Quantity_Sold,
    SUM(Sales.SalesOrderDetail.LineTotal) AS Total_Product_Revenue
FROM Sales.SalesOrderHeader
INNER JOIN Sales.SalesOrderDetail 
    ON Sales.SalesOrderHeader.SalesOrderID = Sales.SalesOrderDetail.SalesOrderID
INNER JOIN Production.Product 
    ON Sales.SalesOrderDetail.ProductID = Production.Product.ProductID
WHERE DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate) = 2014 
  AND DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate) = 3
GROUP BY Production.Product.ProductID, Production.Product.Name
ORDER BY Total_Product_Revenue DESC;


SELECT TOP 10
    Sales.Customer.CustomerID,
    Person.Person.FirstName AS Customer_First_Name,
    Person.Person.LastName AS Customer_Last_Name,
    SUM(Sales.SalesOrderHeader.TotalDue) AS Total_Money_Spent
FROM Sales.SalesOrderHeader
INNER JOIN Sales.Customer 
    ON Sales.SalesOrderHeader.CustomerID = Sales.Customer.CustomerID
INNER JOIN Person.Person 
    ON Sales.Customer.PersonID = Person.Person.BusinessEntityID
WHERE DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate) = 2014 
  AND DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate) = 3
GROUP BY Sales.Customer.CustomerID, Person.Person.FirstName, Person.Person.LastName
ORDER BY Total_Money_Spent DESC;



SELECT TOP 10
    Sales.Customer.CustomerID,
    Person.Person.FirstName AS Customer_First_Name,
    Person.Person.LastName AS Customer_Last_Name,
    SUM(Sales.SalesOrderHeader.TotalDue) AS Total_Money_Spent
FROM Sales.SalesOrderHeader
INNER JOIN Sales.Customer 
    ON Sales.SalesOrderHeader.CustomerID = Sales.Customer.CustomerID
INNER JOIN Person.Person 
    ON Sales.Customer.PersonID = Person.Person.BusinessEntityID
GROUP BY Sales.Customer.CustomerID, Person.Person.FirstName, Person.Person.LastName
ORDER BY Total_Money_Spent DESC;


SELECT 
    DATENAME(YEAR, Sales.SalesOrderHeader.OrderDate) AS OrderYear,
    DATENAME(MONTH, Sales.SalesOrderHeader.OrderDate) AS OrderMonth,
    DATENAME(DAY, Sales.SalesOrderHeader.OrderDate) AS Day_Of_Week,
    COUNT(Sales.SalesOrderHeader.SalesOrderID) AS Total_Orders_Count,
    SUM(Sales.SalesOrderHeader.TotalDue) AS Total_Revenue_Generated
FROM Sales.SalesOrderHeader
GROUP BY DATENAME(YEAR, Sales.SalesOrderHeader.OrderDate), DATENAME(MONTH, Sales.SalesOrderHeader.OrderDate),DATENAME(DAY, Sales.SalesOrderHeader.OrderDate)
ORDER BY Total_Orders_Count DESC;


SELECT 
    CAST(Sales.SalesOrderHeader.OrderDate AS DATE) AS Order_Date,
    COUNT(Sales.SalesOrderHeader.SalesOrderID) AS Total_Orders_Count,
    SUM(Sales.SalesOrderHeader.TotalDue) AS Total_Revenue_Generated
FROM Sales.SalesOrderHeader
GROUP BY CAST(Sales.SalesOrderHeader.OrderDate AS DATE)
ORDER BY Total_Orders_Count DESC;


SELECT 
    Production.ScrapReason.Name AS Scrap_Reason_Name,
    SUM(Production.WorkOrder.ScrappedQty) AS Total_Destroyed_Quantity
FROM Production.WorkOrder
INNER JOIN Production.ScrapReason 
    ON Production.WorkOrder.ScrapReasonID = Production.ScrapReason.ScrapReasonID
GROUP BY Production.ScrapReason.Name
ORDER BY Total_Destroyed_Quantity DESC;

SELECT 
    DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate) AS OrderYear,
    DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate) AS OrderMonth,
    SUM(Sales.SalesOrderDetail.UnitPriceDiscount * Sales.SalesOrderDetail.OrderQty) AS Total_Discount_Value
FROM Sales.SalesOrderHeader
INNER JOIN Sales.SalesOrderDetail 
    ON Sales.SalesOrderHeader.SalesOrderID = Sales.SalesOrderDetail.SalesOrderID
GROUP BY 
    DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate), 
    DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate)
ORDER BY Total_Discount_Value DESC;


SELECT TOP 10
    Production.Product.ProductID,
    Production.Product.Name AS Product_Name,
    SUM(Sales.SalesOrderDetail.UnitPriceDiscount * Sales.SalesOrderDetail.OrderQty) AS Total_Discount_Loss,
    SUM(Sales.SalesOrderDetail.OrderQty) AS Total_Quantity_Sold
FROM Sales.SalesOrderHeader
INNER JOIN Sales.SalesOrderDetail 
    ON Sales.SalesOrderHeader.SalesOrderID = Sales.SalesOrderDetail.SalesOrderID
INNER JOIN Production.Product 
    ON Sales.SalesOrderDetail.ProductID = Production.Product.ProductID
WHERE DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate) = 2013 
  AND DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate) = 5
GROUP BY Production.Product.ProductID, Production.Product.Name
ORDER BY Total_Discount_Loss DESC;
SELECT 
    DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate) AS OrderYear,
    DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate) AS OrderMonth,
    COUNT(Sales.SalesOrderHeader.SalesOrderID) AS Delayed_Orders_Count
FROM Sales.SalesOrderHeader
WHERE Sales.SalesOrderHeader.ShipDate > Sales.SalesOrderHeader.DueDate
GROUP BY 
    DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate), 
    DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate)
ORDER BY Delayed_Orders_Count DESC;

SELECT 
    DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate) AS OrderYear,
    DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate) AS OrderMonth,
    AVG(DATEDIFF(DAY, Sales.SalesOrderHeader.OrderDate, Sales.SalesOrderHeader.ShipDate)) AS Avg_Days_To_Ship,
    COUNT(Sales.SalesOrderHeader.SalesOrderID) AS Total_Orders_Count
FROM Sales.SalesOrderHeader
WHERE Sales.SalesOrderHeader.ShipDate IS NOT NULL
GROUP BY 
    DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate), 
    DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate)
ORDER BY Avg_Days_To_Ship DESC;


SELECT TOP 10
    Production.Product.ProductID,
    Production.Product.Name AS Product_Name,
    SUM(Sales.SalesOrderDetail.UnitPriceDiscount * Sales.SalesOrderDetail.OrderQty) AS Total_Discount_Loss,
    SUM(Sales.SalesOrderDetail.OrderQty) AS Total_Quantity_Sold
FROM Sales.SalesOrderHeader
INNER JOIN Sales.SalesOrderDetail 
    ON Sales.SalesOrderHeader.SalesOrderID = Sales.SalesOrderDetail.SalesOrderID
INNER JOIN Production.Product 
    ON Sales.SalesOrderDetail.ProductID = Production.Product.ProductID
WHERE DATEPART(YEAR, Sales.SalesOrderHeader.OrderDate) = 2013 
  AND DATEPART(MONTH, Sales.SalesOrderHeader.OrderDate) = 5
GROUP BY Production.Product.ProductID, Production.Product.Name
ORDER BY Total_Discount_Loss DESC;


SELECT TOP 5
    Production.ScrapReason.ScrapReasonID,
    Production.ScrapReason.Name AS Scrap_Reason_Name,
    SUM(Production.WorkOrder.ScrappedQty) AS Total_Destroyed_Quantity
FROM Production.WorkOrder
INNER JOIN Production.ScrapReason 
    ON Production.WorkOrder.ScrapReasonID = Production.ScrapReason.ScrapReasonID
GROUP BY Production.ScrapReason.ScrapReasonID, Production.ScrapReason.Name
ORDER BY Total_Destroyed_Quantity DESC;


SELECT TOP 5
    Production.Product.ProductID,
    Production.Product.Name AS Product_Name,
    SUM(Production.WorkOrder.ScrappedQty) AS Destroyed_Quantity_In_Paint
FROM Production.WorkOrder
INNER JOIN Production.Product 
    ON Production.WorkOrder.ProductID = Production.Product.ProductID
INNER JOIN Production.ScrapReason 
    ON Production.WorkOrder.ScrapReasonID = Production.ScrapReason.ScrapReasonID
WHERE Production.ScrapReason.Name = 'Paint process failed'
GROUP BY Production.Product.ProductID, Production.Product.Name
ORDER BY Destroyed_Quantity_In_Paint DESC;

SELECT 
    Sales.Customer.CustomerID,
    Person.Person.FirstName AS Customer_First_Name,
    Person.Person.LastName AS Customer_Last_Name,
    MAX(Sales.SalesOrderHeader.OrderDate) AS Last_Order_Date,
    DATEDIFF(MONTH, MAX(Sales.SalesOrderHeader.OrderDate), (SELECT MAX(OrderDate) FROM Sales.SalesOrderHeader)) AS Months_Since_Last_Order
FROM Sales.SalesOrderHeader
INNER JOIN Sales.Customer 
    ON Sales.SalesOrderHeader.CustomerID = Sales.Customer.CustomerID
INNER JOIN Person.Person 
    ON Sales.Customer.PersonID = Person.Person.BusinessEntityID
GROUP BY Sales.Customer.CustomerID, Person.Person.FirstName, Person.Person.LastName
HAVING DATEDIFF(MONTH, MAX(Sales.SalesOrderHeader.OrderDate), (SELECT MAX(OrderDate) FROM Sales.SalesOrderHeader)) >= 12
ORDER BY Months_Since_Last_Order DESC;



SELECT 
    Sales.SalesTerritory.TerritoryID,
    Sales.SalesTerritory.[Name] AS Territory_Name,
    Sales.SalesTerritory.[Group] AS Region_Group,
    COUNT(Sales.SalesOrderHeader.SalesOrderID) AS Total_Orders_Count,
    SUM(Sales.SalesOrderHeader.SubTotal) AS Pure_Sales_Value,
    SUM(Sales.SalesOrderHeader.Freight) AS Total_Freight_Costs,
    SUM(Sales.SalesOrderHeader.TaxAmt) AS Total_Tax_Paid,
    SUM(Sales.SalesOrderHeader.TotalDue) AS Grand_Total_Revenue
FROM Sales.SalesOrderHeader
INNER JOIN Sales.SalesTerritory 
    ON Sales.SalesOrderHeader.TerritoryID = Sales.SalesTerritory.TerritoryID
GROUP BY Sales.SalesTerritory.TerritoryID, Sales.SalesTerritory.[Name], Sales.SalesTerritory.[Group]
ORDER BY Grand_Total_Revenue DESC;


SELECT 
    Production.ProductCategory.Name AS Category_Name,
    COUNT(Sales.SalesOrderDetail.SalesOrderID) AS Total_Orders_Count,
    SUM(Sales.SalesOrderDetail.OrderQty) AS Total_Quantity_Sold,
    SUM(Sales.SalesOrderDetail.LineTotal) AS Total_Sales_Value
FROM Sales.SalesOrderDetail
INNER JOIN Production.Product 
    ON Sales.SalesOrderDetail.ProductID = Production.Product.ProductID
INNER JOIN Production.ProductSubcategory 
    ON Production.Product.ProductSubcategoryID = Production.ProductSubcategory.ProductSubcategoryID
INNER JOIN Production.ProductCategory 
    ON Production.ProductSubcategory.ProductCategoryID = Production.ProductCategory.ProductCategoryID
GROUP BY Production.ProductCategory.Name
ORDER BY Total_Sales_Value DESC;


SELECT TOP 10
    ProductA.Name AS First_Product_Name,
    ProductB.Name AS Second_Product_Name,
    COUNT(*) AS Times_Bought_Together
FROM Sales.SalesOrderDetail AS OrderDetail1
INNER JOIN Sales.SalesOrderDetail AS OrderDetail2 
    ON OrderDetail1.SalesOrderID = OrderDetail2.SalesOrderID 
    AND OrderDetail1.ProductID < OrderDetail2.ProductID
INNER JOIN Production.Product AS ProductA 
    ON OrderDetail1.ProductID = ProductA.ProductID
INNER JOIN Production.Product AS ProductB 
    ON OrderDetail2.ProductID = ProductB.ProductID
GROUP BY ProductA.Name, ProductB.Name
ORDER BY Times_Bought_Together DESC;
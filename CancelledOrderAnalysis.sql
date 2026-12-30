--CANCELLED ORDER ANALYSIS--
--All Key Performance Indicator ---

--TOTAL ORDERS--
SELECT COUNT(*) AS TotalOrders
FROM Orders;

--CANCELLED ORDERS--
SELECT 
      COUNT(CASE WHEN Order_Status ='Cancelled' THEN 1 END )
	  AS CancelledOrders,
CAST(COUNT(CASE WHEN Order_Status ='Cancelled' THEN 1 END )
*100.0 / COUNT(*) AS decimal(10,2) )AS CancellationRate 
FROM Orders

--NUMBER OF CUSTOMERS--
SELECT COUNT(DISTINCT Customer_ID) AS NoOfCustomers
FROM Orders
WHERE Order_Status ='Cancelled'

--CANCELLED AMOUNT --
SELECT SUM(Quantity* Order_Value_INR - Discount_INR) AS CancelledAmount
FROM Orders
WHERE Order_Status ='Cancelled'

--Maximum order Value --
SELECT MAX(Quantity* Order_Value_INR - Discount_INR) AS CancelledAmount
FROM Orders
WHERE Order_Status ='Cancelled'

--Average  order Value --
SELECT AVG(Quantity* Order_Value_INR - Discount_INR) AS CancelledAmount
FROM Orders
WHERE Order_Status ='Cancelled'

--Cancelled Amount By Payment Method --
SELECT Payment_Method ,
       SUM(Quantity* Order_Value_INR - Discount_INR) AS CancelledAmount
FROM Orders
WHERE Order_Status ='Cancelled'
GROUP BY Payment_Method
ORDER BY CancelledAmount DESC;

--Cancelled Amount By Platform --
SELECT Platform ,
       SUM(Quantity* Order_Value_INR - Discount_INR) AS CancelledAmount
FROM Orders
WHERE Order_Status ='Cancelled'
GROUP BY Platform
ORDER BY CancelledAmount DESC;

--Cancelled Order And Amount By City--
SELECT City,
       COUNT(*) AS CancelledOrder,
       SUM(Quantity* Order_Value_INR - Discount_INR) AS CancelledAmount
FROM Orders
WHERE Order_Status = 'Cancelled'
GROUP BY City
ORDER BY CancelledOrder DESC

--Cancdlled Order trend Overview--
SELECT YEAR(Order_Date_Time) AS OrderDate ,
       SUM(Quantity* Order_Value_INR - Discount_INR) AS CancelledAmount
FROM Orders
WHERE Order_Status='Cancelled'
GROUP BY YEAR(Order_Date_Time);
	
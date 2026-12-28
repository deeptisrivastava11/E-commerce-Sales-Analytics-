--Sales Overviews Analysis--
-- All Key Performance Indicators --

--Total Sales--
SELECT 
SUM(Quantity* Order_Value_INR - Discount_INR) AS TotalSales,
--Total Sales --
AVG(Quantity* Order_Value_INR - Discount_INR) AS AvgOrderValue,
--Average Order Value--
COUNT(*) AS TotalCustomers,
--Total Orders--
COUNT(Customer_ID) AS TotalCustomers
--Total Customers--
FROM Orders ;

--Total Sales By Year And Month--
SELECT YEAR(Order_Date_Time) AS OrderYear,
	   DATENAME(MONTH,Order_Date_Time) AS OrderMonth,
	   SUM(Quantity* Order_Value_INR - Discount_INR) AS TotalSales
FROM Orders
GROUP BY YEAR(Order_Date_Time) ,
	     DATENAME(MONTH,Order_Date_Time),
		 MONTH(Order_Date_Time) 
ORDER BY OrderYear,
         Month(Order_Date_Time),
		 OrderMonth;

--Total Sales By Platform--
SELECT Platform,
	   SUM(Quantity* Order_Value_INR - Discount_INR) AS TotalSales
FROM Orders
GROUP BY Platform
ORDER BY TotalSales DESC;

--Top 5 Product Category By Total Sales --
SELECT TOP 5
	   Product_Category,
	   SUM(Quantity* Order_Value_INR - Discount_INR) AS TotalSales
FROM Orders
GROUP BY Product_Category
ORDER BY TotalSales DESC;

-- Total sales by Payment Method--
SELECT Payment_Method,
SUM(Quantity* Order_Value_INR - Discount_INR) AS TotalSales 
FROM Orders
GROUP BY 
Payment_Method
-- Percentage of payment method--
SELECT
CAST(
COUNT(CASE WHEN Payment_Method ='UPI' THEN 1 END)
*100.0 / COUNT(*) AS Decimal(10,2))  AS UPIPercentage,

CAST(
COUNT(CASE WHEN Payment_Method ='Cash on Delivery' THEN 1 END)
*100.0 / COUNT(*) AS Decimal(10,2))  AS CashonDeliveryPercentage,

CAST(
COUNT(CASE WHEN Payment_Method ='Wallet' THEN 1 END)
*100.0 / COUNT(*) AS Decimal(10,2))  AS WalletPercentage,

CAST(
COUNT(CASE WHEN Payment_Method ='Credit/Debit Card' THEN 1 END)
*100.0 / COUNT(*) AS Decimal(10,2))  AS CreditDebitCardPercentage

FROM Orders

-- Total Sales by order status.--
SELECT 
SUM(CASE WHEN Order_Status = 'Delivered' THEN 
Quantity * Order_Value_INR - Discount_INR END ) AS DeliveredSales ,
--DELIVERED ORDER--
CAST(SUM(CASE WHEN Order_Status = 'Delivered' THEN 1 END )
*100.0 / COUNT(*) AS decimal(10,2) ) AS DeliveredPercentage, 

SUM(CASE WHEN Order_Status = 'Cancelled' THEN 
Quantity * Order_Value_INR - Discount_INR END ) AS CancelledSales ,
--CANCELLED  ORDER--
CAST(SUM(CASE WHEN Order_Status = 'Cancelled' THEN 1 END )
*100.0 / COUNT(*) AS decimal(10,2) ) AS CancelledPercentage ,

SUM(CASE WHEN Order_Status = 'Returned' THEN 
Quantity * Order_Value_INR - Discount_INR END ) AS ReturnedSales ,
--RETURNED  ORDER--
CAST(SUM(CASE WHEN Order_Status = 'Returned' THEN 1 END )
*100.0 / COUNT(*) AS decimal(10,2) ) AS ReturnedPercentage 

FROM Orders


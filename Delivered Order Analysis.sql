--DELIVERED ORDER ANALYSIS--

--All Key Performance Indicators --
SELECT COUNT(*),
       COUNT(CASE WHEN Order_Status = 'Delivered' THEN 1 END ) 
       AS DeliveredOrders,
       CAST(COUNT(CASE WHEN Order_Status = 'Delivered' THEN 1 END ) 
       *100.0 / COUNT(*) AS decimal(10,2) ) AS DeliveryRate ,
       COUNT(CASE WHEN Delivery_Delay_Min =0 AND Order_Status = 'Delivered' THEN 1 END)
       AS OnTimeDelivered ,
       CAST(COUNT(CASE WHEN Delivery_Delay_Min =0 AND Order_Status = 'Delivered' THEN 1 END)
       *100.0 / COUNT(*) AS decimal(10,2) ) AS OnTimeDeliveredPercent
FROM Orders;

--DELIVERED ORDER BY PALTFORM --
SELECT Platform,
       COUNT(*) AS DeliveredOrder
FROM Orders
WHERE Order_Status = 'Delivered'
GROUP BY Platform
ORDER BY DeliveredOrder DESC;

--DELIVERED ORDER BY PAYMENT METHOD --
SELECT Payment_Method,
       COUNT(*) AS DeliveredOrder
FROM Orders
WHERE Order_Status = 'Delivered'
GROUP BY Payment_Method
ORDER BY DeliveredOrder DESC;

--TOP 5 PRODUCT CATEGORY --
SELECT TOP 5 
       Product_Category,
       COUNT(*) AS DeliveredOrder
FROM Orders
WHERE Order_Status = 'Delivered'
GROUP BY Product_Category
ORDER BY DeliveredOrder DESC;

--DELIVERED ORDER BY CITY --
SELECT  
       City,
       COUNT(*) AS DeliveredOrder
FROM Orders
WHERE Order_Status = 'Delivered'
GROUP BY City
ORDER BY DeliveredOrder DESC;



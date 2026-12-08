

/* Question 1: Retrieve all customers who have placed at least one order. */
SELECT DISTINCT Customers.CustomerID,
                Customers.CustomerName,
                Customers.City
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

/* Question 2: Retrieve all customers and their orders, including customers who have not placed any orders. */
SELECT Customers.CustomerID,
       Customers.CustomerName,
       Orders.OrderID,
       Orders.OrderDate,
       Orders.Amount
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID;

/* Question 3: Retrieve all orders and their corresponding customers, including orders placed by unknown customers. */
SELECT Orders.OrderID,
       Orders.CustomerID,
       Customers.CustomerName,
       Orders.OrderDate,
       Orders.Amount
FROM Orders
LEFT JOIN Customers
ON Orders.CustomerID = Customers.CustomerID;

/* Question 4: Display all customers and orders, whether matched or not. */
SELECT c.CustomerID, c.CustomerName, o.OrderID, o.Amount
FROM Customers c
LEFT JOIN Orders o ON c.CustomerID = o.CustomerID
UNION ALL
SELECT o.CustomerID, c.CustomerName, o.OrderID, o.Amount
FROM Orders o
LEFT JOIN Customers c ON o.CustomerID = c.CustomerID
WHERE c.CustomerID IS NULL;

/* Question 5: Find customers who have not placed any orders. */
SELECT Customers.CustomerID,
       Customers.CustomerName
FROM Customers
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Orders.OrderID IS NULL;

/* Question 6: Retrieve customers who made payments but did not place any orders. */
SELECT DISTINCT Customers.CustomerID,
                Customers.CustomerName
FROM Customers
INNER JOIN Payments
ON Customers.CustomerID = Payments.CustomerID
LEFT JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
WHERE Orders.OrderID IS NULL;

/* Question 7: Generate a list of all possible combinations between Customers and Orders. */
SELECT Customers.CustomerName,
       Orders.OrderID
FROM Customers
CROSS JOIN Orders;

/* Question 8: Show all customers along with order and payment amounts in one table. */
-- Output grain: one row per customer, including customers with no activity.
WITH OrderTotals AS (
    SELECT CustomerID, SUM(Amount) AS OrderAmount
    FROM Orders
    GROUP BY CustomerID
), PaymentTotals AS (
    SELECT CustomerID, SUM(Amount) AS PaymentAmount
    FROM Payments
    GROUP BY CustomerID
)
SELECT c.CustomerID, c.CustomerName,
       COALESCE(o.OrderAmount, 0) AS OrderAmount,
       COALESCE(p.PaymentAmount, 0) AS PaymentAmount
FROM Customers c
LEFT JOIN OrderTotals o ON c.CustomerID = o.CustomerID
LEFT JOIN PaymentTotals p ON c.CustomerID = p.CustomerID
ORDER BY c.CustomerID;

/* Question 9: Retrieve all customers who have both placed orders and made payments. */
SELECT DISTINCT Customers.CustomerID,
                Customers.CustomerName
FROM Customers
INNER JOIN Orders
ON Customers.CustomerID = Orders.CustomerID
INNER JOIN Payments
ON Customers.CustomerID = Payments.CustomerID;

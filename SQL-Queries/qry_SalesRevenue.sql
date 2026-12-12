SELECT Sales.SaleID, Customers.FirstName, Customers.LastName, Sales.PaymentMethod, SUM(SaleDetails.Quantity * SaleDetails.UnitPrice) AS TotalSale
FROM (Customers INNER JOIN Sales ON Customers.CustomerID = Sales.CustomerID) INNER JOIN SaleDetails ON Sales.SaleID = SaleDetails.SaleID
GROUP BY Sales.SaleID, Customers.FirstName, Customers.LastName, Sales.PaymentMethod;

/*
 1. Add a new supplier
 */
 INSERT INTO suppliers(SupplierID, CompanyName, ContactName, ContactTitle)
 VALUE (30, 'The Big Nate', 'Nathanael Paim', 'Software Dev');

/*
 2. Add a new product provided by that supplier
 */
 Insert Into products(ProductID, ProductName, SupplierID, CategoryID, QuantityPerUnit)
 VALUE (78, 'Macbooks', 30, 4, '10 kg boxes');

UPDATE products
SET UnitPrice = 10.0
where ProductID = 78;

/*
 3.List all products and their suppliers.
 */
 SELECT *
 from products
 join suppliers on products.SupplierID = suppliers.SupplierID;

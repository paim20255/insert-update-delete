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

/*
 4. Raise the price of your new product by 15%
 */
 UPDATE products
 SET UnitPrice = 11.50
 where ProductID = 78;

/*
 5.List the products and prices of all products from that supplier.
 */
SELECT ProductName, UnitPrice
from products
join suppliers on products.SupplierID = suppliers.SupplierID
where suppliers.SupplierID = 30;

/*
 6.Delete the new product.
 */
 DELETE FROM products
 where ProductID = 78;

/*
 7.Delete the new supplier.
 */
 DELETE FROM suppliers
 where SupplierID = 30;

/*
8.List all products.
 */
 SELECT *
 FROM products;

/*
 9. List all suppliers.
 */
 SELECT *
 FROM suppliers;
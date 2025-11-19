--Student ID 67040249122	
--Student Name Ratthaphoom Dongyasopha

-- *********แบบฝึกหัด Basic Query #2 ***************
 
--1. จงแสดงรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย เฉพาะสินค้าประเภท Seafood
--แบบ Product
select ProductID, ProductName, UnitPrice 
from Categories As C, Products As P
where C.CategoryID = P.CategoryID AND CategoryName = 'Seafood'

--แบบ Join
select ProductID, ProductName, UnitPrice
from Categories As C JOIN Products As P ON C.CategoryID = P.CategoryID
where CategoryName = 'Seafood'

---------------------------------------------------------------------
--2.จงแสดงชื่อบริษัทลูกค้า ประเทศที่ลูกค้าอยู่ และจำนวนใบสั่งซื้อที่ลูกค้านั้น ๆ ที่รายการสั่งซื้อในปี 1997
--แบบ Product
select CompanyName, Country, COUNT(OrderID) As NumOrders 
from  Customers As Cu, Orders As O
where Cu.CustomerID = O.CustomerID
	  AND YEAR(OrderDate) = 1997
group by CompanyName, Country

--แบบ Join
select CompanyName, Country, COUNT(OrderID) As NumOrders 
from Customers As Cu JOIN Orders As O ON Cu.CustomerID = O.CustomerID
where YEAR(OrderDate) = 1997
group by CompanyName, Country

---------------------------------------------------------------------
--3. จงแสดงรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย ชื่อบริษัทและประเทศที่จัดจำหน่ายสินค้านั้น ๆ
--แบบ Product
select ProductID, ProductName, UnitPrice, CompanyName
from Products AS P, Suppliers As S
where P.SupplierID = S.SupplierID

--แบบ Join
select ProductID, ProductName, UnitPrice, CompanyName
from Products AS P JOIN Suppliers As S ON P.SupplierID = S.SupplierID

---------------------------------------------------------------------
--4. ชื่อ-นามสกุลของพนักงานขาย ตำแหน่งงาน และจำนวนใบสั่งซื้อที่แต่ละคนเป็นผู้ทำรายการขาย 
--เฉพาะที่ทำรายการขายช่วงเดือนมกราคม-เมษายน ปี 1997 และแสดงเฉพาะพนักงานที่ทำรายการขายมากกว่า 10 ใบสั่งซื้อ 
--แบบ Product
select FirstName + SPACE(3) + LastName AS EmployeeName, Title,
	   COUNT(OrderID) AS NumOrders
from Employees AS E, Orders AS O
where E.EmployeeID = O.EmployeeID
	  AND OrderDate BETWEEN '1997-01-01' AND '1997-04-30'
group by FirstName, LastName, Title
having COUNT(OrderID) > 10

--แบบ Join
select FirstName + SPACE(3) + LastName AS EmployeeName, Title,
	   COUNT(OrderID) AS NumOrders
from Employees AS E JOIN Orders AS O ON E.EmployeeID = O.EmployeeID
where OrderDate BETWEEN '1997-01-01' AND '1997-04-30'
group by FirstName, LastName, Title
having COUNT(OrderID) > 10


---------------------------------------------------------------------
--5.จงแสดงรหัสสินค้า ชื่อสินค้า ยอดขายรวม(ไม่คิดส่วนลด) ของสินค้าแต่ละชนิด
--แบบ Product
select P.ProductID, ProductName, SUM(OD.UnitPrice * Quantity) AS SumPrice
from [Order Details] AS OD, Products AS P
where OD.ProductID = P.ProductID
group by P.ProductID, ProductName
order by ProductID ASC

--แบบ Join
select P.ProductID, ProductName, SUM(OD.UnitPrice * Quantity) AS SumPrice
from [Order Details] AS OD JOIN Products AS P ON OD.ProductID = P.ProductID
group by P.ProductID, ProductName
order by ProductID ASC

---------------------------------------------------------------------
/*6.จงแสดงรหัสบริษัทจัดส่ง ชื่อบริษัทจัดส่ง จำนวนใบสั่งซื้อที่จัดส่งไปยังประเทศสหรัฐอเมริกา, 
อิตาลี, สหราชอาณาจักร, แคนาดา ในเดือนมกราคม-สิงหาคม ปี 1997 */
--แบบ Product
select ShipperID, CompanyName, COUNT(OrderID) AS NumShippedOrder
from Orders AS O, Shippers AS S
where O.ShipVia = S.ShipperID
	  AND ShipCountry IN ('USA', 'Italy', 'UK', 'Canada')
	  AND ShippedDate BETWEEN '1997-01-01' AND '1997-08-31'
group by ShipperID, CompanyName

--แบบ Join
select ShipperID, CompanyName, COUNT(OrderID) AS NumShippedOrder
from Orders AS O JOIN  Shippers AS S ON O.ShipVia = S.ShipperID
where ShipCountry IN ('USA', 'Italy', 'UK', 'Canada')
	  AND ShippedDate BETWEEN '1997-01-01' AND '1997-08-31'
group by ShipperID, CompanyName

---------------------------------------------------------------------
-- *** 3 ตาราง ****
/*7 : จงแสดงเลขเดือน ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) เฉพาะรายการสั่งซื้อที่ทำรายการขายในปี 1996 
และจัดส่งไปยังประเทศสหราชอาณาจักร,เบลเยี่ยม, โปรตุเกส ของพนักงานขายชื่อ Nancy Davolio */
--แบบ Product
select MONTH(OrderDate) AS Month_No, SUM(UnitPrice * Quantity) AS SumPrice
from Orders AS O, [Order Details] AS OD, Employees AS E
where O.OrderID = OD.OrderID AND O.EmployeeID = E.EmployeeID
	  AND YEAR(OrderDate) = 1996
	  AND ShipCountry IN ('UK', 'Belgium', 'Protugal')
	  AND FirstName = 'Nancy' AND LastName = 'Davolio'
group by MONTH(OrderDate)

--แบบ Join
select MONTH(OrderDate) AS Month_No, SUM(UnitPrice * Quantity) AS SumPrice
from Orders AS O JOIN [Order Details] AS OD ON O.OrderID = OD.OrderID
				 JOIN Employees AS E ON O.EmployeeID = E.EmployeeID
where YEAR(OrderDate) = 1996
	  AND ShipCountry IN ('UK', 'Belgium', 'Protugal')
	  AND FirstName = 'Nancy' AND LastName = 'Davolio'
group by MONTH(OrderDate)

--------------------------------------------------------------------------------

/*8 : จงแสดงข้อมูลรหัสลูกค้า ชื่อบริษัทลูกค้า และยอดรวม(ไม่คิดส่วนลด) เฉพาะใบสั่งซื้อที่ทำรายการสั่งซื้อในเดือน มค. ปี 1997 
จัดเรียงข้อมูลตามยอดสั่งซื้อมากไปหาน้อย*/
--แบบ Product
select C.CustomerID, CompanyName, SUM(UnitPrice * Quantity) AS SumPrice
from [Order Details] AS OD, Orders AS O, Customers AS C
where OD.OrderID = O.OrderID AND O.CustomerID = C.CustomerID
	  AND OrderDate BETWEEN '1997-01-01' AND '1997-01-31'
group by C.CustomerID, CompanyName
order by SumPrice DESC

--แบบ Join
select C.CustomerID, CompanyName, SUM(UnitPrice * Quantity) AS SumPrice
from [Order Details] AS OD JOIN Orders AS O ON OD.OrderID = O.OrderID
						   JOIN Customers AS C ON O.CustomerID = C.CustomerID
where  OrderDate BETWEEN '1997-01-01' AND '1997-01-31'
group by C.CustomerID, CompanyName
order by SumPrice DESC

---------------------------------------------------------------------------------

/*9 : จงแสดงรหัสผู้จัดส่ง ชื่อบริษัทผู้จัดส่ง ยอดรวมค่าจัดส่ง เฉพาะรายการสั่งซื้อที่ Nancy Davolio เป็นผู้ทำรายการขาย*/
--แบบ Product
select ShipperID, CompanyName, SUM(Freight) AS Sum_Freight
from Shippers AS S, Orders AS O, Employees AS E
where S.ShipperID = O.ShipVia AND O.EmployeeID = E.EmployeeID
	  AND FirstName = 'Nancy' AND LastName = 'Davolio'
group by ShipperID, CompanyName

--แบบ Join
select ShipperID, CompanyName, SUM(Freight) AS Sum_Freight
from Shippers AS S JOIN Orders AS O ON S.ShipperID = O.ShipVia
				   JOIN Employees AS E ON O.EmployeeID = E.EmployeeID
where FirstName = 'Nancy' AND LastName = 'Davolio'
group by ShipperID, CompanyName

---------------------------------------------------------------------------------
/*10 : จงแสดงข้อมูลรหัสใบสั่งซื้อ วันที่สั่งซื้อ รหัสลูกค้าที่สั่งซื้อ ประเทศที่จัดส่ง จำนวนที่สั่งซื้อทั้งหมด ของสินค้าชื่อ Tofu ในช่วงปี 1997*/
--แบบ Product
select O.OrderID, OrderDate, CompanyName, ShipCountry, Quantity
from [Order Details] AS OD, Orders AS O, Products AS P, Customers AS C
where OD.OrderID = O.OrderID AND OD.ProductID = P.ProductID 
	  AND O.CustomerID = C.CustomerID
	  AND ProductName = 'Tofu' AND YEAR(OrderDate) = 1997
order by O.OrderID ASC

--แบบ Join
select O.OrderID, OrderDate, CompanyName, ShipCountry, Quantity
from [Order Details] AS OD JOIN Orders AS O ON OD.OrderID = O.OrderID
						   JOIN Products AS P ON P.ProductID = OD.ProductID
						   JOIN Customers AS C ON O.CustomerID = C.CustomerID
where ProductName = 'Tofu' AND YEAR(OrderDate) = 1997
order by O.OrderID ASC

-----------------------------------------------------------------------------
/*11 : จงแสดงข้อมูลรหัสสินค้า ชื่อสินค้า ยอดขายรวม(ไม่คิดส่วนลด) ของสินค้าแต่ละรายการเฉพาะที่มีการสั่งซื้อในเดือน มค.-สค. ปี 1997*/
--แบบ Product
select P.ProductID, ProductName, SUM(OD.UnitPrice * Quantity) AS SumPrice 
from Products AS P, [Order Details] AS OD, Orders AS O
where P.ProductID = OD.ProductID AND O.OrderID = OD.OrderID
      AND OrderDate BETWEEN '1997-01-01' AND '1997-08-31'
group by P.ProductID, ProductName

--แบบ Join
select P.ProductID, ProductName, SUM(OD.UnitPrice * Quantity) AS SumPrice 
from Products AS P JOIN [Order Details] AS OD ON P.ProductID = OD.ProductID
				   JOIN Orders AS O ON O.OrderID = OD.OrderID
where OrderDate BETWEEN '1997-01-01' AND '1997-08-31'
group by P.ProductID, ProductName

-----------------------------------------------------------------------------
-- *** 4 ตาราง ****
/*12 : จงแสดงข้อมูลรหัสประเภทสินค้า ชื่อประเภทสินค้า ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) เฉพาะที่มีการจัดส่งไปประเทศสหรัฐอเมริกา ในปี 1997*/
--แบบ Product
select C.CategoryID, CategoryName, SUM(OD.UnitPrice * Quantity) AS SumPrice
from Orders AS O, Categories AS C, Products AS P, [Order Details] AS OD
where O.OrderID = OD.OrderID 
	  AND OD.ProductID = P.ProductID 
	  AND P.CategoryID = C.CategoryID 
	  AND ShipCountry = 'USA' AND YEAR(ShippedDate) = 1997
group by C.CategoryID, CategoryName

--แบบ Join
select C.CategoryID, CategoryName, SUM(OD.UnitPrice * Quantity) AS SumPrice
from Categories AS C JOIN Products AS P ON P.CategoryID = C.CategoryID 
					 JOIN [Order Details] AS OD ON OD.ProductID = P.ProductID  
					 JOIN Orders AS O ON O.OrderID = OD.OrderID
where ShipCountry = 'USA' AND YEAR(ShippedDate) = 1997
group by C.CategoryID, CategoryName

----------------------------------------------------------------------------
/*13 : จงแสดงรหัสพนักงาน ชื่อและนามสกุล(แสดงในคอลัมน์เดียวกัน) ยอดขายรวมของพนักงานแต่ละคน เฉพาะรายการขายที่จัดส่งโดยบริษัท Speedy Express 
ไปยังประเทศสหรัฐอเมริกา และทำการสั่งซื้อในปี 1997 */
--แบบ Product
select E.EmployeeID, FirstName+' '+LastName AS EmployeeName, SUM(UnitPrice * Quantity) AS SaleVolume
from Employees AS E, Shippers AS S, Orders AS O, [Order Details] AS OD
where OD.OrderID = O.OrderID
      AND E.EmployeeID = O.EmployeeID
	  AND S.ShipperID = O.ShipVia
	  AND CompanyName = 'Speedy Express' AND ShipCountry = 'USA'
	  AND YEAR(OrderDate) = 1997
group by E.EmployeeID, FirstName, LastName

--แบบ Join
select E.EmployeeID, FirstName+' '+LastName AS EmployeeName, SUM(UnitPrice * Quantity) AS SaleVolume
from Employees AS E JOIN Orders AS O ON E.EmployeeID = O.EmployeeID
					JOIN Shippers AS S ON O.ShipVia = S.ShipperID
					JOIN [Order Details] AS OD ON O.OrderID = OD.OrderID
	
where CompanyName = 'Speedy Express' AND ShipCountry = 'USA'
	  AND YEAR(OrderDate) = 1997
group by E.EmployeeID, FirstName, LastName

--------------------------------------------------------------------------
/*14 : จงแสดงรหัสสินค้า ชื่อสินค้า ยอดขายรวม เฉพาะสินค้าที่นำมาจัดจำหน่ายจากประเทศญี่ปุ่น และมีการสั่งซื้อในปี 1997 และจัดส่งไปยังประเทศสหรัฐอเมริกา */
--แบบ Product
SELECT P.ProductID, P.ProductName, ROUND(SUM(OD.Quantity * OD.Quantity - (1-OD.Discount)),2) as total
FROM Products P, Suppliers S, [Order Details] OD, Orders O
WHERE (P.SupplierID = S.SupplierID 
	AND P.ProductID = OD.ProductID 
	AND OD.OrderID = O.OrderID)
	AND (S.Country = 'Japan' 
	AND YEAR(O.OrderDate)='1997' 
	AND O.ShipCountry='USA')
GROUP BY P.ProductID, P.ProductName

--แบบ Join
SELECT P.ProductID, P.ProductName, ROUND(SUM(OD.Quantity * OD.Quantity - (1-OD.Discount)),2) as total
FROM Products P JOIN Suppliers S ON P.SupplierID = S.SupplierID 
				JOIN [Order Details] OD ON P.ProductID = OD.ProductID
				JOIN Orders O ON OD.OrderID = O.OrderID
WHERE S.Country='Japan' 
	AND YEAR(O.OrderDate)='1997' 
	AND O.ShipCountry='USA'
GROUP BY P.ProductID, P.ProductName

----------------------------------------------------------------------------
-- *** 5 ตาราง ***
/*15 : จงแสดงรหัสลูกค้า ชื่อบริษัทลูกค้า ยอดสั่งซื้อรวมของการสั่งซื้อสินค้าประเภท Beverages ของลูกค้าแต่ละบริษัท  และสั่งซื้อในปี 1997 จัดเรียงตามยอดสั่งซื้อจากมากไปหาน้อย*/
--แบบ Product
SELECT c.CustomerID, c.CompanyName, ROUND(SUM(od.Quantity * od.Quantity - (1-od.Discount)),2) as sumtotal
FROM Customers AS c, Orders AS o, [Order Details] AS od, Products AS p, Categories AS ca
WHERE (c.CustomerID=o.CustomerID 
	AND o.OrderID=od.OrderID 
	AND od.ProductID=p.ProductID 
	AND p.CategoryID=ca.CategoryID)
	AND (ca.CategoryName='Beverages' 
	AND YEAR(o.OrderDate)='1997')
GROUP BY c.CustomerID, c.CompanyName
ORDER BY sumTotal DESC

--แบบ Join
SELECT c.CustomerID, c.CompanyName, ROUND(SUM(od.Quantity * od.Quantity - (1-od.Discount)),2) as sumtotal
FROM Customers AS c JOIN Orders AS o ON c.CustomerID=o.CustomerID
				 JOIN [Order Details] AS od ON o.OrderID=od.OrderID  
				 JOIN Products AS p ON od.ProductID=p.ProductID  
				 JOIN Categories AS ca ON p.CategoryID=ca.CategoryID
WHERE ca.CategoryName='Beverages' 
	AND YEAR(o.OrderDate)='1997'
GROUP BY c.CustomerID, c.CompanyName
ORDER BY sumTotal DESC

---------------------------------------------------------------------------
/*16 : จงแสดงรหัสผู้จัดส่ง ชื่อบริษัทที่จัดส่ง จำนวนใบสั่งซื้อที่จัดส่งสินค้าประเภท Seafood ไปยังประเทศสหรัฐอเมริกา ในปี 1997 */
--แบบ Product
SELECT s.ShipperID, s.CompanyName, COUNT(*) as num
FROM Shippers AS s, Orders AS o, [Order Details] AS od, Products AS p, Categories AS ca
WHERE (s.ShipperID = o.ShipVia 
	AND o.OrderID=od.OrderID 
	AND od.ProductID=p.ProductID 
	AND p.CategoryID=ca.CategoryID)
	AND (ca.CategoryName='Seafood' 
	AND o.ShipCountry='USA' 
	AND YEAR(o.OrderDate)='1997')
GROUP BY s.ShipperID, s.CompanyName

--แบบ Join
SELECT s.ShipperID, s.CompanyName, COUNT(*) as num
FROM Shippers AS s JOIN Orders AS o ON s.ShipperID = o.ShipVia
				JOIN [Order Details] AS od ON o.OrderID=od.OrderID  
				JOIN Products AS p ON od.ProductID=p.ProductID 
				JOIN Categories AS ca ON p.CategoryID=ca.CategoryID
WHERE ca.CategoryName='Seafood' 
	AND o.ShipCountry='USA' 
	AND YEAR(o.OrderDate)='1997'
GROUP BY s.ShipperID, s.CompanyName

---------------------------------------------------------------------------
-- *** 6 ตาราง ***
/*17 : จงแสดงรหัสประเภทสินค้า ชื่อประเภท ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) ที่ทำรายการขายโดย Margaret Peacock ในปี 1997 
และสั่งซื้อโดยลูกค้าที่อาศัยอยู่ในประเทศสหรัฐอเมริกา สหราชอาณาจักร แคนาดา */

--แบบ Product
SELECT c.CategoryID, c.CategoryName, ROUND(SUM(od.Quantity * od.Quantity),2) as sumtotal
FROM Categories AS c, Products AS p, [Order Details] AS od, Orders AS o, Customers AS cu, Employees AS e
WHERE (c.CategoryID=p.CategoryID
	AND p.ProductID=od.ProductID
	AND od.OrderID=o.OrderID
	AND o.CustomerID=cu.CustomerID
	AND o.EmployeeID=e.EmployeeID)
	AND (e.FirstName='Margaret' 
	AND e.LastName='Peacock' 
	AND YEAR(o.OrderDate)='1997' 
	AND cu.Country IN ('USA','UK','Canada'))
GROUP BY c.CategoryID, c.CategoryName

--แบบ Join
SELECT c.CategoryID, c.CategoryName, ROUND(SUM(od.Quantity * od.Quantity),2) as sumtotal
FROM Categories AS c JOIN Products AS p ON c.CategoryID=p.CategoryID 
				  JOIN [Order Details] AS od ON p.ProductID=od.ProductID 
				  JOIN Orders AS o ON od.OrderID=o.OrderID 
				  JOIN Customers AS cu ON o.CustomerID=cu.CustomerID 
				  JOIN Employees AS e On o.EmployeeID=e.EmployeeID
WHERE e.FirstName='Margaret' 
	AND e.LastName='Peacock' 
	AND YEAR(o.OrderDate)='1997' 
	AND cu.Country IN ('USA','UK','Canada')
GROUP BY c.CategoryID, c.CategoryName

---------------------------------------------------------------------------
/*18 : จงแสดงรหัสสินค้า ชื่อสินค้า ยอดสั่งซื้อรวม(ไม่คิดส่วนลด) ของสินค้าที่จัดจำหน่ายโดยบริษัทที่อยู่ประเทศสหรัฐอเมริกา ที่มีการสั่งซื้อในปี 1997 
จากลูกค้าที่อาศัยอยู่ในประเทศสหรัฐอเมริกา และทำการขายโดยพนักงานที่อาศัยอยู่ในประเทศสหรัฐอเมริกา */

--แบบ Product
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.Quantity * od.Quantity),2) as sumtotal
FROM Products AS p, Suppliers AS s, [Order Details] AS od, Orders AS o, Employees AS e, Customers AS c
WHERE (p.SupplierID=s.SupplierID
	AND p.ProductID=od.ProductID
	AND od.OrderID=o.OrderID
	AND o.EmployeeID=e.EmployeeID
	AND o.CustomerID=c.CustomerID)
	AND (s.Country='USA'
	AND YEAR(o.OrderDate)='1997' 
	AND c.Country='USA'
	AND e.Country='USA')
GROUP BY p.ProductID, p.ProductName

--แบบ Join
SELECT p.ProductID, p.ProductName, ROUND(SUM(od.Quantity * od.Quantity),2) as sumtotal
FROM Products AS p JOIN Suppliers AS s ON p.SupplierID=s.SupplierID 
				JOIN [Order Details] AS od ON p.ProductID=od.ProductID 
				JOIN Orders AS o ON od.OrderID=o.OrderID 
				JOIN Employees AS e ON o.EmployeeID=e.EmployeeID
				JOIN Customers AS c ON o.CustomerID=c.CustomerID
WHERE s.Country='USA'
	AND YEAR(o.OrderDate)='1997' 
	AND c.Country='USA'
	AND e.Country='USA'
GROUP BY p.ProductID, p.ProductName

---------------------------------------------------------------------------

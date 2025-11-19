--Student ID 67040249122	
--Student Name Ratthaphoom Dongyasopha

-- *********แบบฝึกหัด Basic Query #1 ***************
--1. แสดงข้อมูลสินค้า 10 รายการแรก
select top 10 * 
from products;
--2. จงแสดงข้อมูล รหัสพนักงาน ชื่อ นามสกุล ของพนักงานทุกคน
select EmployeeID, FirstName, LastName 
from Employees 

--3. แสดงรหัสพนักงาน ชื่อและนามสกุลต่อกัน อายุ ของพนักงานแต่ละคน
select EmployeeID,(FirstName + space(3) + LastName),
	   YEAR(GETDATE()) - YEAR(BirthDate) as Age
from Employees

/*4. แสดงข้อมูลรหัสสินค้า ชื่อสินค้า ราคาต่อหน่วย จำนวนคงเหลือ รหัสประเภทสินค้า
จัดเรียงข้อมูลตามรหัสประเภทสินค้า จากน้อยไปหามาก และจำนวนคงเหลือจากมากไปหาน้อย */
select ProductID,ProductName,UnitPrice,UnitsInStock,CategoryID 
from Products
order by CategoryID asc, UnitsInStock desc

--5. แสดงจำนวนรายการสินค้าที่จัดอยู่ในประเภทสินค้ารหัส 1
select count(*) as จำนวนรายการสินค้า
from Products where CategoryID = 1

--6. แสดงจำนวนลูกค้าที่อยู่ในประเทศสหรัฐอเมริกา
select count(*) as จำนวนลูกค้าที่อยู่ในประเทศสหรัฐอเมริกา 
from Customers where Country ='USA'

--7. แสดงจำนวนใบสั่งซื้อที่จัดส่งไปยังประเทศฝรั่งเศส ในปี 1997
select  count(*) as NumOrders
from Orders where ShipCountry = 'France' AND YEAR(ShippedDate) = '1997'

--8. แสดงราคาต่อหน่วยของสินค้าที่แพงสุด และถูกที่สุด
select MAX(UnitPrice) as MAX_Price, MIN(UnitPrice) AS MIN_Price
from Products

--แสดงราคาต่อหน่วยของสินค้าที่แพงสุด
select * 
from Products
where UnitPrice  = (select MAX(UnitPrice) from Products)

--9. จงแสดงอายุของพนักงานที่มากสุดและอายุน้อยสุด
select MAX(YEAR(GETDATE()) - YEAR(BirthDate)) AS Max_Age,
	   MIN(YEAR(GETDATE()) - YEAR(BirthDate)) AS Min_Age
from Employees

--10. แสดงรหัสสินค้า ราคาต่อหน่วย จำนวนที่ซื้อ ราคารวม ของรายการสั่งซื้อที่อยู่ในใบสั่งซื้อหมายเลข 10248
select ProductID, UnitPrice, Quantity, (UnitPrice * Quantity) AS SumPrice
from [Order Details]
where OrderID = 10248

--11. แสดงยอดสั่งซื้อรวมของใบสั่งซื้อหมายเลข 10248
select SUM(UnitPrice * Quantity) AS TotalPrice
from [Order Details]
where OrderID = 10248

--12. แสดงอายุเฉลี่ยของพนักงาน
select AVG(YEAR(GETDATE()) - YEAR(BirthDate)) AS Average_Age
from Employees

--13. แสดงรหัสประเภทสินค้าและจำนวนรายการสินค้าในแต่ละประเภท
select CategoryID, count(productID) AS NumProducts
from Products
group by CategoryID

/*14. แสดงรหัสประเภทสินค้าและจำนวนรายการสินค้าในแต่ละประเภท 
เฉพาะประเภทสินค้าที่มีรายการสินค้าอยู่ในประเภทนั้น 10 รายการขึ้นไป */
select CategoryID, COUNT(*) as num
from Products
where UnitsInStock >= 10
group by CategoryID

--15. แสดงชื่อประเทศและจำนวนลูกค้าที่อยู่ในแต่ละประเทศ เฉพาะประเทศที่มีลูกค้าไม่ถึง 5 ราย
select Country, COUNT(*) as num
from Customers
group by Country
having COUNT(*) < 5

/*16. แสดงรหัสใบสั่งซื้อและยอดสั่งซื้อรวมในแต่ละใบสั่งซื้อ เฉพาะใบสั่งซื้อที่มียอดสั่งซื้อรวมเกิน $10000
จัดเรียงข้อมูลตามยอดสั่งซื้อรวมจากมากไปหาน้อย */
select OrderID, sum(OrderID) as total
from [Order Details]
group by OrderID
having sum(OrderID) > 10000
order by total DESC

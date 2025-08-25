
-- Task by : Nada Ehab --
-------------------------
USE AdventureWorks;
GO


Alter Schema HumanResources transfer HR.Employee

/*
Display all the data from the Employee table 
(HumanResources Schema)  
*/
SELECT *
FROM HumanResources.Employee;

/*
Display the Employee National ID, LoginID, JobTitle from 
the Employee table (HumanResources Schema) as a report 
to your manager. 
*/

Select NationalIDNumber , LoginID, Title 
from HumanResources.Employee

/*
Display the Contact Title,FirstName and LastName for 
those holding Title ‘Ms” OR  LastName=’Antrim’ 
*/

Select * from Person.Contact
Select 
    Title,
    FirstName,
    LastName
From Person.Contact
Where Title = 'Ms.' 
   OR LastName = 'Antrim'


/*
Display the Contact Title, FirstName,LastName 
who is not holding Title ‘Ms”. 
*/

Select Title,
    FirstName,
    LastName
From Person.Contact
Where Title != 'Ms.'


/*
SDisplay all Contacts with a Title ‘Ms.’ & a FirstName ‘Catherine’.
In addition to displaying anyone else with a LastName ‘Adams’ 
regardless of  his/her Title and FirstName. 
*/

Select  
    Title,
    FirstName,
    LastName From Person.Contact
Where (Title = 'Ms.' And FirstName = 'Catherine')
Or LastName = 'Adams'

/*
Display the SalesOrderID, ShipDate of the SalesOrderHearder table 
(Sales schema) to designate SalesOrders that occurred within 
the period ‘7/28/2002’ and ‘7/29/2002’ 
*/

Select SalesOrderID, ShipDate
from Sales.SalesOrderHeader
Where ShipDate Between '2002-07-28' and '2002-07-29';


/*
Display only Products(Production schema) with a StandardCost 
below $110.00 (show ProductID, Name only) 
*/

Select ProductID, [Name] 
       from Production.Product
	   Where StandardCost < 110.00

/*
Display ProductID, Name if its weight is unknown (Null). 
*/

Select ProductID , [Name] 
      From Production.Product
	  Where Weight is Null 
	  
/*
Display each product name along with its its sub categoray name
and category name.  
*/


SELECT 
    p.Name AS ProductName,
    ps.Name AS SubCategoryName,
    pc.Name AS CategoryName
FROM Production.Product p
Inner Join Production.ProductSubcategory ps 
    On p.ProductSubcategoryID = ps.ProductSubcategoryID
Inner Join Production.ProductCategory pc 
    On ps.ProductCategoryID = pc.ProductCategoryID;


/*
Display all Products with  a Silver, Black, or Red Color 
(use in keyword).
*/

Select [Name],Color From Production.Product
Where Color in ('Silver','Black','Red')

/*
 Display any Product with a Name starting with the letter B
*/
Select [Name]
From Production.Product
Where [Name] Like 'B%';

/*
Display the Sub Categories that contain products start with B letter
(Use Sub Queries).
*/
Select [Name] 
From Production.ProductSubcategory
Where ProductSubcategoryID In (
    Select ProductSubcategoryID 
    From Production.Product
    Where [Name] Like 'B%'
);


/*
Calculate sum of TotalDue for each OrderDate in Sales.
SalesOrderHeader table for the period between  
'7/1/2001' and '7/31/2001' 
*/
Select * from Sales.SalesOrderHeader

Select SUM(TotalDue)  AS TotalDueSum, OrderDate
From Sales.SalesOrderHeader
Where OrderDate Between '7/1/2001' and '7/31/2001'
Group by OrderDate

/*
Display the Employees HireDate 
(note no repeated values are allowed) 
*/

SELECT Distinct HireDate
FROM HumanResources.Employee
/*
Calculate the average of the unique ListPrices and category id 
in the Product table for each product category id which 
have average listPrice>1000 
a- Group by Category name instead of Category ID. 
*/

Select 
    AVG(Distinct P.ListPrice) AS ListPrice_AVG,
    PSC.ProductCategoryID
From Production.Product P
Inner Join Production.ProductSubcategory PSC
    ON P.ProductSubcategoryID = PSC.ProductSubcategoryID
Group by PSC.ProductCategoryID
Having AVG(Distinct P.ListPrice) > 1000;


-- by name 
select 
    AVG(distinct P.ListPrice) AS ListPrice_AVG,
    PC.Name
FROM Production.Product P
Inner Join Production.ProductSubcategory PSC
    ON P.ProductSubcategoryID = PSC.ProductSubcategoryID
Inner Join Production.ProductCategory PC
    ON PSC.ProductCategoryID = PC.ProductCategoryID
Group by PC.Name
Having AVG(distinct P.ListPrice) > 1000;


/*
 Display the Product Name and its ListPrice within the 
 values of 100 and 120 The list should has the following format  
"The [product name] is only! [List price]" 
(the list will be sorted according to its ListPrice value) 
*/
Select 'The ' + [Name] + ' is only! ' + CAST(ListPrice AS VARCHAR) AS ProductInfo
From Production.Product
Where ListPrice BETWEEN 100 AND 120
Order by ListPrice;

 
 /*
using union statement, retrieve the today’s date in different 
styles. 
 */

 SELECT CONVERT(VARCHAR, GETDATE(), 101) AS TodayDateStyle -- mm/dd/yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 103) -- dd/mm/yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 104) -- dd.mm.yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 105) -- dd-mm-yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 110) -- mm-dd-yyyy
UNION
SELECT CONVERT(VARCHAR, GETDATE(), 112) -- yyyymmdd


--Bonus:  
/*
Use sys schema to display columns’ names and data types on 
“Product” table in Adventureworks. 
*/

select name, system_type_id
from sys.columns
where object_id = OBJECT_ID('Production.Product')

Select 
    c.name AS ColumnName,
    t.name AS DataType
From sys.columns c
Join sys.types t 
    ON c.user_type_id = t.user_type_id
Where c.object_id = OBJECT_ID('Production.Product');
select * from sys.all_columns

   
/*Display all the data from the Employee table 
(HumanResources Schema)  
Using Sql Server management studio query. 
*/
Select * From HumanResources.Employee;
/*
Try using Temp Tables. 
*/
-- Step 1: Create and fill a temporary table with data from Employee
Create Table #EmployeeInfo
(
Id int Primary Key,
EmpFirstName varchar(20),
EmpLastName varchar(20),
)

Insert INTO #EmployeeInfo 
Values
     (1,'Nada','Ehab')

Select * 
From #EmployeeInfo;

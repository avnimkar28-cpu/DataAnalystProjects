-- KPI

select round(sum(SalesAmount),2)as Total_Sales,sum(Profit)as Total_Profit,count(distinct CustomerFullname)as Total_Customers,
count(SalesOrderNumber) as Total_order
from sales;

-- YEAR WISE SALES

select year(dates) as Years,round(sum(salesamount),2) as Total_Sales from sales
group by year(dates)
order by dates;


--  REGION WISE SALES

select SalesTerritoryGroup, round(sum(salesamount),2) as Total_Sales from sales 
join sales_territory on  sales.SalesTerritoryKey = sales_territory.SalesTerritoryKey 
group by salesTerritoryGroup;


-- MONTH WISE SALES

select monthname(dates) as Month,round(sum(salesamount),2) as Total_Sales from sales
group by month(dates);

-- QUARTER WISE SALES

select Year(dates) as Years , concat("Q",quarter(dates)) as Quarters,round(sum(salesamount),2) as Total_Sales from sales
group by Year(dates) , quarter(dates)
order by Year(dates) asc ;

-- TOP 5 CUSTOMERS from all of the years

select CustomerFullname,round(sum(salesamount),2) as Total_Sales from sales
group by CustomerFullname
order by Total_Sales Desc
limit 5;
 
 -- TOP 10 PRODUCTS
 
 select ProductName,round(sum(salesamount),2) as Total_Sales from sales
 join product on  sales.productkey = product.productkey 
group by ProductName
order by Total_Sales Desc
limit 10;
 
 -- VIEW
 
 create view Category_CountrywiseSales as select SalesTerritoryCountry, round(sum(salesamount),2) as Total_Sales, EnglishProductCategoryName from sales 
join sales_territory on  sales.SalesTerritoryKey = sales_territory.SalesTerritoryKey 
join product on sales.productKey = product.productKey
group by SalesTerritoryCountry,EnglishProductCategoryName
order by SalesTerritoryCountry ;

  select * from Category_CountrywiseSales;
  
  
 -- CATEGORY WISE SALES
 
 Select EnglishProductCategoryName, round(sum(salesamount),2) from sales
 join product on sales.productKey = product.productKey
 group by EnglishProductCategoryName;
 
 
 -- Year Over Years

SELECT 
    YEAR(dates) AS Years,
    ROUND(SUM(salesamount), 2) AS Total_Sales,
    ROUND(
        SUM(salesamount) - LAG(SUM(salesamount)) OVER (ORDER BY YEAR(dates)),
        2
    ) AS YOY_Change
FROM sales
GROUP BY YEAR(dates)
ORDER BY Years;



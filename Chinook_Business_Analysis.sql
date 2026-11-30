-- =====================================================
-- PROJECT: CHINOOK MUSIC STORE BUSINESS ANALYSIS
-- Database: Chinook
-- Purpose: Analyze music sales and customer purchasing behavior to support business decisions.
-- =====================================================
USE Chinook;
GO

-- SECTION 1: DATABASE EXPLORATION
select name from sys.tables
order by name

-- SECTION 2: DATA QUALITY CHECK
DECLARE @SQL NVARCHAR(MAX) = '';
SELECT @SQL = @SQL +
    'SELECT ''' + s.name + '.' + t.name + ''' AS TableName, ' +
    '''' + c.name + ''' AS ColumnName, ' +
    'COUNT(*) AS MissingValues ' +
    'FROM ' + QUOTENAME(s.name) + '.' + QUOTENAME(t.name) +
    ' WHERE ' + QUOTENAME(c.name) + ' IS NULL UNION ALL '
FROM sys.tables t
JOIN sys.schemas s
    ON t.schema_id = s.schema_id
JOIN sys.columns c
    ON t.object_id = c.object_id
WHERE t.is_ms_shipped = 0
  AND t.name <> 'sysdiagrams';

IF @SQL = ''
BEGIN
    PRINT 'No tables or columns were found.';
END
ELSE
BEGIN
    SET @SQL = LEFT(@SQL, LEN(@SQL) - 9);
    SET @SQL = 'SELECT * FROM (' + @SQL + ') AS NullCheck
                WHERE MissingValues > 0
                ORDER BY TableName, ColumnName;';

    EXEC sp_executesql @SQL;
END;

-- SECTION 3: SAMPLE DATA EXPLORATION
select top 5 * from dbo.Customer

select top 5 * from dbo.Invoice

select top 5 * from dbo.InvoiceLine

select top 5 * from dbo.Genre

select top 5 * from dbo.Track

-- SECTION 4: BUSINESS OVERVIEW
SELECT COUNT(*) AS TotalCustomers FROM dbo.Customer;

SELECT COUNT(*) AS TotalInvoices FROM dbo.Invoice;

SELECT COUNT(*) AS TotalTracks FROM dbo.Track;

SELECT COUNT(*) AS TotalInvoiceLines FROM dbo.InvoiceLine;

-- SECTION 5: POPULAR MUSIC GENRES IN THE USA
SELECT g.Name as Genre, 
sum(il.Quantity) as TracksSold,
SUM(il.UnitPrice * il.Quantity) AS TotalRevenue
FROM dbo.Invoice i
JOIN dbo.InvoiceLine il ON i.InvoiceId = il.InvoiceId
JOIN dbo.Track t ON il.TrackId = t.TrackId
JOIN dbo.Genre g ON t.GenreId = g.GenreId
WHERE i.BillingCountry = 'USA'
GROUP BY g.name
ORDER BY TracksSold DESC;

-- SECTION 6: REVENUE ANALYSIS BY GENRE
SELECT g.Name AS Genre,
    SUM(il.Quantity) AS TracksSold,
    SUM(il.UnitPrice * il.Quantity) AS TotalRevenue
FROM dbo.InvoiceLine AS il
INNER JOIN dbo.Track AS t
    ON il.TrackId = t.TrackId
INNER JOIN dbo.Genre AS g
    ON t.GenreId = g.GenreId
GROUP BY g.Name
ORDER BY TotalRevenue DESC;

-- SECTION 7: REVENUE ANALYSIS BY ARTIST
select top 5 * from dbo.Artist

SELECT ar.Name AS Artist,
sum(il.Quantity) as TracksSold,
SUM(il.UnitPrice * il.Quantity) AS TotalRevenue
FROM dbo.InvoiceLine AS il
JOIN dbo.Track AS t ON il.TrackId = t.TrackId
JOIN dbo.Album AS al ON t.AlbumId = al.AlbumId
JOIN dbo.Artist AS ar ON al.ArtistId = ar.ArtistId
GROUP BY ar.Name
ORDER BY TotalRevenue DESC;

-- SECTION 8: SALES PERFORMANCE BY EMPLOYEE
select * from dbo.Employee

select e.EmployeeId, e.FirstName AS Name,    
    COUNT(DISTINCT c.CustomerId) AS CustomersSupported,
    COUNT(DISTINCT i.InvoiceId) AS InvoiceCount, 
    sum(i.Total) AS TotalSales
from dbo.Employee e
JOIN dbo.Customer c ON e.EmployeeId=c.SupportRepId
JOIN dbo.Invoice i ON i.CustomerId=c.CustomerId
GROUP BY e.EmployeeId, e.FirstName
ORDER BY TotalSales DESC;

-- SECTION 9: SALES PERFORMANCE BY COUNTRY
SELECT
    BillingCountry,
    COUNT(*) AS InvoiceCount,
    SUM(Total) AS TotalSales
FROM dbo.Invoice
GROUP BY BillingCountry
ORDER BY TotalSales DESC;

-- SECTION 10: MONTHLY AND YEARLY SALES TRENDS
SELECT
    YEAR(InvoiceDate) AS SalesYear,
    MONTH(InvoiceDate) AS SalesMonth,
    DATENAME(MONTH, InvoiceDate) AS MonthName,
    COUNT(InvoiceId) AS TotalInvoices,
    SUM(Total) AS MonthlyRevenue,

    CASE
        WHEN MONTH(InvoiceDate) = 12
        THEN CAST(
            SUM(SUM(Total)) OVER (
                PARTITION BY YEAR(InvoiceDate)
            ) AS VARCHAR(20)
        )
        ELSE ''
    END AS AnnualRevenue

FROM dbo.Invoice
GROUP BY YEAR(InvoiceDate), MONTH(InvoiceDate),DATENAME(MONTH, InvoiceDate)
ORDER BY SalesYear,SalesMonth;


-- SECTION 11: FULL ALBUM VS. PARTIAL ALBUM PURCHASES
WITH AlbumTrackCount AS
(
    SELECT AlbumId, COUNT(*) AS TotalTracks
    FROM dbo.Track
    GROUP BY AlbumId
),
PurchasedTracks AS
(
    SELECT
        il.InvoiceId,
        t.AlbumId,
        COUNT(DISTINCT il.TrackId) AS TracksPurchased
    FROM dbo.InvoiceLine AS il
    JOIN dbo.Track AS t ON il.TrackId = t.TrackId
    GROUP BY
        il.InvoiceId,
        t.AlbumId
),
PurchaseClassification AS
(
    SELECT
        p.InvoiceId,
        p.AlbumId,
        p.TracksPurchased,
        atc.TotalTracks,
        CASE
            WHEN p.TracksPurchased = atc.TotalTracks
            THEN 'Full Album'
            ELSE 'Partial Album'
        END AS PurchaseType
    FROM PurchasedTracks AS p
    JOIN AlbumTrackCount AS atc
        ON p.AlbumId = atc.AlbumId
)

SELECT
    PurchaseType,
    COUNT(*) AS PurchaseCount,
    CAST(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER ()
        AS DECIMAL(10,2)
    ) AS PurchasePercentage
FROM PurchaseClassification
GROUP BY PurchaseType
ORDER BY PurchaseCount DESC;


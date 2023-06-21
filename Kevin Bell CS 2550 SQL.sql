--Kevin Bell
--CS 2550 SQL
--Dr. Ball
--Assignment #1
--Summer 2023

--1. 
SELECT
    custfirstname,
    custlastname
FROM
    customer
ORDER BY
    custlastname,
    custfirstname;

--2. 
SELECT
    empfirstname,
    emplastname
FROM
    employee
WHERE
    emplastname LIKE 'J%'
ORDER BY
    emplastname ASC,
    empfirstname ASC;

--3. 
SELECT
    custno          AS "Customer",
    custfirstname
    || ' '
    || custlastname AS "FullName",
    custcity        AS city,
    custstate       AS st,
    custzip         AS "Zip"
FROM
    customer
WHERE
        custcity = 'Seattle'
    AND custstate = 'WA'
ORDER BY
    custzip,
    "FullName";

--4. 
SELECT
    prodno,
    prodname  AS "Product Name",
    prodmfg   AS "MANUFACTURER",
    prodprice AS "Price"
FROM
    product
WHERE
    prodprice > 50.00
ORDER BY
    prodprice DESC;

--5.
SELECT
    empfirstname
    || ' '
    || emplastname AS employeename,
    empphone       AS phone,
    empcommrate    AS "Commission"
FROM
    employee
WHERE
        empcommrate >= 0.02
    AND empcommrate <= 0.04
ORDER BY
    empcommrate,
    empphone;

--6.
SELECT
    ordno    AS "Order",
    custno   AS "Customer",
    empno    AS "employee",
    ordname  AS "Recipient",
    ordcity  AS "City",
    ordstate AS "state"
FROM
    ordertbl
WHERE
    ordcity IN ( 'Seattle', 'Denver' )
    AND ordstate IN ( 'WA', 'CO' )
ORDER BY
    ordno;

--7.
SELECT
    ordno  AS "Order",
    prodno AS "Product",
    qty    AS quantity
FROM
    ordline
WHERE
    qty IN ( 10, 5, 3 )
ORDER BY
    qty DESC,
    ordno ASC;

--8.
SELECT
    ordno,
    orddate   AS orderdate,
    ordname   AS recipient,
    ordstreet AS street,
    ordcity   AS city,
    ordstate  AS st
FROM
    ordertbl
WHERE
    ordname LIKE '%y%'
ORDER BY
    ordno;

--9.
SELECT
    prodno,
    prodname         AS productname,
    prodmfg          AS manufacturer,
    prodprice        AS price,
    prodnextshipdate AS next_ship_date
FROM
    product
WHERE
    prodnextshipdate IS NOT NULL
ORDER BY
    price;

--10.
SELECT DISTINCT
    ordcity AS city
FROM
    ordertbl
ORDER BY
    city;

# SQL Assignment 1

Write a series of Oracle SQL query statements using the Student database which consists of the following schema: OrderEntrySchema.pdf

.

We will use this just for this assignment.        

                                 

This assignment will be completed using Oracle. The CS Athena remote terminal server has SQLDeveloper installed and is available for student use.

You can also connect to Oracle by Installing SQL Developer on your own computer. If you are off campus then you need to connect through the campus VPN (https://vpn.weber.edu/

Links to an external site.).

                                 
Step 1

Complete the assignment by performing the following:

    Connect to the WSU/CS Oracle Server (you will get instructions from Dr. Ball).
    General instructions for downloading SQL Developer are in modules.

 
Step 2

Create a text file named FirstNameLastNameCS2550SQL01.sql. (You might have to start by naming it a .txt file and then renaming it later.)

Paste each of your SQL statements into the file.

Make sure that each SQL statement is terminated with a semi-colon because it may cause problems otherwise.

It is essential that your submitted queries are formatted as specified.

Remember that just because you get the expected results does not mean that the query is correct. The query must answer the question specifically, even if data in the database were to change.

--------------------------------------------------------

    List the names (first and last name) of all customers in alphabetical order (last name then first name).
     

    CUSTFIRSTNAME        CUSTLASTNAME                  
    -------------------- ------------------------------
    Mike                 Boren                         
    Jim                  Glussman                      
    Sheri                Gordon                        
    Todd                 Hayes                         
    Mary                 Hill                          
    Sharon               Johnson                       
    Wally                Jones                         
    Candy                Kendall                       
    Bob                  Mann                          
    Harry                Sanders                       
    Larry                Styles                        
    Beth                 Taylor                        
    Ron                  Thompson                      
    Homer                Wells                         
    Betty                Wise                          
    Jerry                Wyatt                         

    16 rows selected. 

     

     

    2. List the first and last names of Employees with a last name starting with “J”.
    Sort them in alphabetical order last name then first name.
     

    EMPFIRSTNAME         EMPLASTNAME                   
    -------------------- ------------------------------
    Joe                  Jenkins                       
    Thomas               Johnson 

     

    3. List the customer number, full name (as one column) city, state, and zip for all customers who live in Seattle WA. Sort by zip then full name. Be sure and name the columns correctly and get the upper and lower case to match the results.
     

    Customer FullName                                            CITY                 ST Zip       
    -------- --------------------------------------------------- -------------------- -- ----------
    C2388597 Beth Taylor                                         Seattle              WA 98103-1121
    C8574932 Wally Jones                                         Seattle              WA 98105-1093
    C8654390 Candy Kendall                                       Seattle              WA 98105-3345
    C9857432 Homer Wells                                         Seattle              WA 98105-4322
    C3340959 Betty Wise                                          Seattle              WA 98178-3311


    4. List the product number, product name, product manufacturer, and product price for all products that cost more than $50.00. Arrange in order of product prices in descending order (highest to lowest). Match column names and cases correctly.
     

    PRODNO   Product Name                   MANUFACTURER              Price
    -------- ------------------------------ -------------------- ----------
    P1114590 R3000 Color Laser Printer      Connex                      699
    P0036577 19 inch Color Monitor          ColorMeg, Inc.              319
    P4200344 36-Bit Color Scanner           UV Components            199.99
    P0036566 17 inch Color Monitor          ColorMeg, Inc.              169
    P1556678 CVP Ink Jet Color Printer      Connex                       99
    P9995676 Battery Back-up System         Cybercx                      89

    6 rows selected. 

     

    5. List the employee name as one column, the phone number, and the commission for all employees whose commission is greater than or equal to 0.02 and less than or equal to 0.04. Arrange by commission then phone. Name columns appropriately and match the case.
     

    EMPLOYEENAME                                        PHONE           Commission
    --------------------------------------------------- --------------- ----------
    Joe Jenkins                                         (303) 221-9875         .02
    Mary Hill                                           (303) 556-9871         .02
    Landi Santos                                        (303) 789-1234         .02
    Colin White                                         (303) 221-4453         .04
    Amy Tang                                            (303) 556-4321         .04

     

    6. List the Order number, customer number, employee number, ordname, ordcity, and ordstate for all orders sent to Seattle WA or Denver CO. Order by order number. Name the columns appropriately and do the case correctly.
     

    Order    Customer employee Recipient                                          City                           ST
    -------- -------- -------- -------------------------------------------------- ------------------------------ --
    O1455122 C8574932 E9345771 Wally Jones                                        Seattle                        WA
    O1615141 C8654390 E8544399 Candy Kendall                                      Seattle                        WA
    O2233457 C2388597 E9884325 Beth Taylor                                        Seattle                        WA
    O2334661 C0954327 E1329594 Mrs. Ruth Gordon                                   Seattle                        WA
    O3331222 C1010398          Jim Glussman                                       Denver                         CO
    O3377543 C9128574 E8843211 Jerry Wyatt                                        Denver                         CO
    O4714645 C2388597 E1329594 Beth Taylor                                        Seattle                        WA
    O5511365 C3340959 E9884325 Betty White                                        Seattle                        WA
    O9919699 C9857432 E9954302 Homer Wells                                        Seattle                        WA

    9 rows selected. 

     

    7. List the order number, product number, and quantity for orders placed with a quantity of 10, 5, or 3 (use the IN clause). Order the list by quantity (in descending order) then the order number. Name columns appropriately with the correct case.
     

    Order    Product    QUANTITY
    -------- -------- ----------
    O6565656 P0036566         10
    O7959898 P1412138          5
    O7959898 P1556678          5
    O7959898 P3455443          5
    O7959898 P6677900          5
    O7989497 P1445671          3

    6 rows selected. 

     

    8. List the order number, order date, recipient, order street, order city, and order state for orders where the recipient has a "y" in the name. 
    Arrange the list by order number. Name columns appropriately and use the correct case.
     

    ORDNO    ORDERDATE   RECIPIENT                                           STREET                                          CITY                        ST
    -------- --------- -------------------------------------------------- -------------------------------------------------- ------------------------------ --
    O1231231 23-JAN-07 Larry Styles                                       9825 S. Crest Lane                                 Bellevue                       WA
    O1241518 10-FEB-07 Todd Hayes                                         1400 NW 88th                                       Lynnwood                       WA
    O1455122 09-JAN-07 Wally Jones                                        411 Webber Ave.                                    Seattle                        WA
    O1615141 23-JAN-07 Candy Kendall                                      456 Pine St.                                       Seattle                        WA
    O2233457 12-JAN-07 Beth Taylor                                        2396 Rafter Rd                                     Seattle                        WA
    O3377543 15-JAN-07 Jerry Wyatt                                        16212 123rd Ct.                                    Denver                         CO
    O4714645 11-JAN-07 Beth Taylor                                        2396 Rafter Rd                                     Seattle                        WA
    O5511365 22-JAN-07 Betty White                                        4334 153rd NW                                      Seattle                        WA
    O6565656 20-JAN-07 Mr. Jack Sibley                                    166 E. 344th                                       Renton                         WA
    O7847172 23-JAN-07 Harry Sanders                                      1280 S. Hill Rd.                                   Fife                           WA
    O8979495 23-JAN-07 HelenSibley                                        206 McCaffrey                                      Renton                         WA

    11 rows selected. 


    9. List the Product number, product name, product manufacturer, product price, and product next ship date for those products that have a ship date.
    Arrange the list by Product price. Name the columns appropriately

    PRODNO   PRODUCTNAME                    MANUFACTURER               PRICE SHIPDATE 
    -------- ------------------------------ -------------------- ---------- ---------
    P3455443 Color Ink Jet Cartridge        Connex                       38 22-JAN-07
    P9995676 Battery Back-up System         Cybercx                      89 01-FEB-07
    P1556678 CVP Ink Jet Color Printer      Connex                       99 22-JAN-07
    P0036566 17 inch Color Monitor          ColorMeg, Inc.              169 20-FEB-07
    P4200344 36-Bit Color Scanner           UV Components            199.99 29-JAN-07
    P0036577 19 inch Color Monitor          ColorMeg, Inc.              319 20-FEB-07
    P1114590 R3000 Color Laser Printer      Connex                      699 22-JAN-07

    7 rows selected. 


    10. Provide a list of distinct cities from the ORDERTBL table where orders have been shipped.
    Arrange the list in order of city name. Name column appropriately

    CITY                          
    ------------------------------
    Bellevue
    Denver
    Des Moines
    Englewood
    Fife
    Littleton
    Lynnwood
    Monroe
    Renton
    Seattle

    10 rows selected. 

Expected Results

I will run your .sql file and match your results with the excepted results above. See the rubric for more details.


== We're Using GitHub Under Protest ==

This project is currently hosted on GitHub.  This is not ideal; GitHub is a
proprietary, trade-secret system that is not Free and Open Souce Software
(FOSS).  We are deeply concerned about using a proprietary system like GitHub
to develop our FOSS project. I have a [website](https://bellKevin.me) where the
project contributors are actively discussing how we can move away from GitHub
in the long term.  We urge you to read about the [Give up GitHub](https://GiveUpGitHub.org) campaign 
from [the Software Freedom Conservancy](https://sfconservancy.org) to understand some of the reasons why GitHub is not 
a good place to host FOSS projects.

If you are a contributor who personally has already quit using GitHub, please
email me at **bellKevin@pm.me** for how to send us contributions without
using GitHub directly.

Any use of this project's code by GitHub Copilot, past or present, is done
without our permission.  We do not consent to GitHub's use of this project's
code in Copilot.

![Logo of the GiveUpGitHub campaign](https://sfconservancy.org/img/GiveUpGitHub.png)

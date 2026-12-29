--From the table CUSTOMER perform the following queries:

CREATE TABLE CUSTOMER_ALL
(	ORDERID INT,
	CNAME VARCHAR(20),
	PRODUCT VARCHAR(20),
	CATEGORY VARCHAR(20),
	AMOUNT INT,	
	ORDERYEAR INT,
	CITY VARCHAR(20)
);


INSERT INTO CUSTOMER_ALL
VALUES (101, 'RAHUL', 'LAPTOP', 'ELECTRONICS', 65000, 2024, 'RAJKOT'),
	   (102, 'PRIYA', 'MOBILE', 'ELECTRONICS', 25000, 2023, 'SURAT'),
	   (103, 'AMIT', 'TABLE', 'FURNITURE', 12000, 2022, 'AHMEDABAD'),
	   (104, 'NEHA', 'CHAIR', 'FURNITURE', 8000, 2024, 'BARODA'),
	   (105, 'VISHAL', 'TV', 'ELECTRONICS', 45000, 2025, 'MORBI'),
	   (106, 'RIYA', 'SOFA', 'FURNITURE', 30000, 2023, 'SURAT'),
	   (107, 'MEHUL', 'AC', 'ELECTRONICS', 40000, 2022, 'RAJKOT'),
	   (108, 'KRUNAL', 'BED', 'FURNITURE', 40000, 2025, 'JAMNAGAR');

SELECT * FROM CUSTOMER_ALL


--Part –> A

--1. Display top 3 highest amount orders.

WITH HIGH_AMT AS
(
	SELECT ORDERID,CNAME,
	DENSE_RANK() OVER(ORDER BY AMOUNT DESC) AS RK
	FROM CUSTOMER_ALL
)
SELECT *
FROM HIGH_AMT
WHERE RK <=3

--2. Display second highest order amount.

WITH SEC_HIGH_AMT AS
(
	SELECT ORDERID,CNAME,
	DENSE_RANK() OVER(ORDER BY AMOUNT DESC) AS RK
	FROM CUSTOMER_ALL
)
SELECT *
FROM SEC_HIGH_AMT
WHERE RK = 2

--3. Display customers whose order amount is greater than category average amount.

WITH AVG_AMT AS
(
	SELECT *,
	AVG(AMOUNT) OVER (PARTITION BY CATEGORY
					  ORDER BY CATEGORY) AS AVERAGE
	FROM CUSTOMER_ALL
)
SELECT * 
FROM AVG_AMT
WHERE AVERAGE < AMOUNT

--4. Display categories having average amount greater than 30000.

WITH AMT AS
(
	SELECT *,
	AVG(AMOUNT) OVER (PARTITION BY CATEGORY) AS AV
	FROM CUSTOMER_ALL
)
SELECT * 
FROM AMT
WHERE AV > 30000

--5. Display highest amount order from each category.

WITH HIGHEST_AMT AS
(
	SELECT *,
	MAX(AMOUNT) OVER (PARTITION BY CATEGORY) AS MAX_AMT
	FROM CUSTOMER_ALL
)
SELECT DISTINCT CATEGORY
FROM HIGHEST_AMT

--6. Display lowest amount order from each category.

WITH LOWEST_AMT AS
(
	SELECT *,
	MIN(AMOUNT) OVER (PARTITION BY CATEGORY) AS MIN_AMT
	FROM CUSTOMER_ALL
)
SELECT DISTINCT CATEGORY
FROM LOWEST_AMT

--7. Display categories having more than 3 orders.

WITH COUNT_ORDER AS
(
	SELECT *,
	COUNT(ORDERID) OVER (PARTITION BY CATEGORY) AS COUNT_OD
	FROM CUSTOMER_ALL
)
SELECT DISTINCT CATEGORY, COUNT_OD
FROM COUNT_ORDER
WHERE COUNT_OD > 3

--8. Display city-wise total order amount.

WITH C_A AS 
(	SELECT *,
	SUM(AMOUNT) OVER(PARTITION BY CITY) AS TA
	FROM CUSTOMER_ALL
)
SELECT DISTINCT CITY, TA 
FROM C_A

--9. Display category having highest average order amount.

WITH H_A AS 
(	SELECT CATEGORY,
	AVG(AMOUNT) OVER(PARTITION BY CATEGORY) AS TA
	FROM CUSTOMER_ALL
)
SELECT DISTINCT *
FROM H_A
WHERE TA = (
			SELECT MAX(TA) FROM H_A)

--10. Display cumulative order amount in ascending order of amount.



--Part –> B

--11. Display category-wise top 2 highest amount orders.

WITH SEC_HIGH_AMT AS
(
	SELECT *,
	ROW_NUMBER() OVER(	PARTITION BY CATEGORY
						ORDER BY AMOUNT DESC) AS RK
	FROM CUSTOMER_ALL
)
SELECT *
FROM SEC_HIGH_AMT
WHERE RK <= 2

--12. Display customers whose amount is closest to category average amount.

--13. Display previous, current and next order amount together.

--14. Display customers whose amount is greater than previous customer's amount.

--15. Display customers whose rank and dense rank are different.


--Part –> C

--16. Display orders whose amount is neither highest nor lowest in their category.

--17. Display category-wise difference between highest and lowest amount.

--18. Display customers whose amount is greater than all FURNITURE category orders.

--19. Display categories where all orders are above 10000.

--20. Display customers whose amount difference from category topper is minimum.
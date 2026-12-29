--Part –> A

--1. Implement scalar function to return "Welcome to DBMS Lab".

CREATE OR ALTER FUNCTION FN_DBMS
()
RETURNS VARCHAR(30)
AS
BEGIN
		RETURN 'Welcome to DBMS Lab'
END

SELECT dbo.FN_DBMS()

--2. Implement scalar function to calculate simple interest.

CREATE OR ALTER FUNCTION FN_SIMPLE_INTEREST
(@P DECIMAL(7,3), 
 @R DECIMAL(7,3),
 @T DECIMAL(7,3)
)
RETURNS DECIMAL(7,3)
AS
BEGIN
		RETURN (@P * @R * @T)/100
END

SELECT dbo.FN_SIMPLE_INTEREST (100,2,5)

--3. Implement scalar function to find difference in days between two dates.

CREATE OR ALTER FUNCTION FN_DATE_DIFF
(@D1 DATE,
 @D2 DATE
)
RETURNS INT
AS
BEGIN
		RETURN DATEDIFF(DAY,@D1,@D2)
END

SELECT dbo.FN_DATE_DIFF ('2025-09-09','2026-09-09')

--4. Implement scalar function to check whether number is odd or even.

CREATE OR ALTER FUNCTION FN_ODD_EVEN
(@NUM INT)
RETURNS VARCHAR(30)
AS
BEGIN
		DECLARE @ANS VARCHAR(30)

		IF @NUM % 2 = 0
			SET @ANS = 'EVEN'
		ELSE
			SET @ANS = 'ODD'
		RETURN @ANS
END

SELECT dbo.FN_ODD_EVEN (5)

--5. Implement scalar function to print numbers from 1 to N.

CREATE OR ALTER FUNCTION FN_PRINT_TO_N
(@N INT)
RETURNS VARCHAR(30)
AS
BEGIN
		DECLARE @I INT = 1
		DECLARE @ANS VARCHAR(30) = 0

		WHILE @I <= @N
			BEGIN
				SET @ANS = @ANS + CAST(@I AS VARCHAR(30)) + ' '
				SET @I = @I + 1
			END
		RETURN @ANS
END

SELECT dbo.FN_PRINT_TO_N (5)


--Part –> B

--6. Implement scalar function to calculate factorial of given number.

CREATE OR ALTER FUNCTION FN_FACTORIAL
(@NUM INT)
RETURNS INT 
AS
BEGIN 
		DECLARE @I INT = 1, @FACT INT = 1

		WHILE @I <= @NUM
			BEGIN
				SET @FACT = @FACT * @I
				SET @I = @I + 1
			END
		RETURN @FACT
END

SELECT dbo.FN_FACTORIAL (4)

--7. Implement scalar function to check palindrome number.

CREATE OR ALTER FUNCTION FN_PALINDROME
(@NUM INT)
RETURNS VARCHAR(30)
AS
BEGIN
		DECLARE @ORIGINAL INT = @NUM, @D INT,
				@REV INT = 0, @RESULT VARCHAR(30)

		WHILE @NUM > 0
			BEGIN
				SET @D = @NUM % 10
				SET @REV = @REV * 10 + @D
				SET @NUM = @NUM / 10
			END

		IF @ORIGINAL = @REV
			RETURN ' IS PALINDROME'

		RETURN ' IS NOT PALINDROME'
END

SELECT dbo.FN_PALINDROME (1241)

--8. Implement scalar function to find maximum of three numbers.

CREATE OR ALTER FUNCTION FN_MAX
(@N1 INT, @N2 INT, @N3 INT)
RETURNS VARCHAR(30)
AS
BEGIN
		DECLARE @ANS INT
END

--9. Implement scalar function to calculate square and cube of a number.


--From the table EMPLOYEE perform the following queries:

--Part –> C

--10. Implement scalar function to return employee full details using EID.

--11. Implement scalar function to return highest salary from a given department.

--12. Implement scalar function to count total employees in EMPLOYEE table.

--13. Implement scalar function to find total experience of employee using JoiningYear.

--14. Implement scalar function to return total number of employees in a given department.

--15. Implement scalar function to count total employees from a given city.
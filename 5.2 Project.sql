--Mason Ford
-- Question 1
SELECT USERID
FROM UserBase
MINUS
SELECT USERID
FROM Orders;


-- Question 2
SELECT ProductCode
FROM ProductList
MINUS
SELECT ProductCode
FROM Reviews;

-- Question 3
SELECT u.*, 
       CASE 
           WHEN TRUNC(MONTHS_BETWEEN(SYSDATE, u.BIRTHDAY)/12) >= 18 THEN 'Adult'
           ELSE 'Minor'
       END AS AgeGroup
FROM UserBase u;


-- Question 4
SELECT p.*, 
       CASE 
           WHEN p.PRICE <= 20 THEN 'On Sale'
           ELSE 'Base Price'
       END AS PriceStatus
FROM ProductList p;


-- Question 5
SELECT ul.USERID
FROM UserLibrary ul
JOIN UserProfile up ON ul.USERID = up.USERID
WHERE ul.ProductCode = 'GAME6';


-- Question 6
SELECT ProductCode
FROM Wishlist
WHERE Position IN (1,2)
INTERSECT
SELECT ProductCode
FROM Reviews
WHERE Rating >= 3;


-- Question 7
SELECT u1.USERNAME, u1.BIRTHDAY
FROM UserBase u1
JOIN UserBase u2 ON u1.BIRTHDAY = u2.BIRTHDAY
WHERE u1.USERID <> u2.USERID;


-- Question 8
SELECT *
FROM UserLibrary ul
CROSS JOIN Wishlist w;


-- Question 9
SELECT TO_CHAR(USERID) AS ID, USERNAME AS Name
FROM UserBase
UNION ALL
SELECT ProductCode AS ID, ProductName AS Name
FROM ProductList;

-- Question 10
SELECT ChatID AS ID, Content AS Activity
FROM ChatLog
UNION ALL
SELECT UserID AS ID, Description AS Activity
FROM UserProfile;


-- Question 11
SELECT USERNAME
FROM UserBase
MINUS
SELECT u.USERNAME
FROM UserBase u
JOIN Infractions i ON u.USERID = i.USERID;


-- Question  12
SELECT TITLE, DESCRIPTION
FROM CommunityRules
MINUS
SELECT c.TITLE, c.DESCRIPTION
FROM CommunityRules c
JOIN Infractions i ON c.RULENUM = i.RULENUM;


-- Question 13
SELECT u.USERNAME, u.EMAIL
FROM UserBase u
JOIN Infractions i ON u.USERID = i.USERID
WHERE i.PENALTY IS NOT NULL;


-- Question 14
SELECT i.DateAssigned AS DateEvent
FROM Infractions i
INTERSECT
SELECT us.DateSubmitted AS DateEvent
FROM UserSupport us;


-- Question 15
SELECT TITLE, PENALTY
FROM CommunityRules c
JOIN Infractions i ON c.RULENUM = i.RULENUM;


-- Question 16
SELECT c.*, 
       CASE 
           WHEN c.SeverityPoint >= 10 THEN 'Bannable'
           ELSE 'Appealable'
       END AS RuleStatus
FROM CommunityRules c;


-- Question 17
SELECT us.*, 
       CASE 
           WHEN us.STATUS <> 'CLOSED' AND us.DateUpdated < SYSDATE - 7 THEN 'High Priority'
       END AS Priority
FROM UserSupport us;


-- Question 18
SELECT *
FROM UserSupport us
CROSS JOIN Infractions i;


-- Question 19
SELECT TicketID, DateUpdated
FROM UserSupport
WHERE STATUS = 'CLOSED'
  AND TRUNC(DateUpdated) = TRUNC(SYSDATE);


-- Question 20
SELECT USERID AS ID, USERNAME AS Name
FROM UserBase
UNION ALL
SELECT USERID AS ID, PENALTY AS Name
FROM Infractions;

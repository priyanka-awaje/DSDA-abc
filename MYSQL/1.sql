SELECT *
FROM Accounts
WHERE (AccountType = 'Savings' OR AccountType = 'Checking')
AND Balance > 10000;

SELECT *
FROM Accounts
WHERE AccountType = 'Checking'
AND Balance > 5000
AND Balance < 20000;
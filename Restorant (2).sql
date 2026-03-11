CREATE DATABASE Restaurant;
USE Restaurant;

	CREATE TABLE [Tables]
	(
		Id INT PRIMARY KEY IDENTITY,
		[Number] INT
	)

	CREATE TABLE Meats
	(
		Id INT PRIMARY KEY IDENTITY,
		[Name] NVARCHAR(255),
		Price Decimal(6,2)
	)

		CREATE TABLE Orders
	(
		Id INT PRIMARY KEY IDENTITY,
		MeatsId INT FOREIGN KEY REFERENCES Meats(Id),
		TablesId INT FOREIGN KEY REFERENCES [Tables](Id),
		[Date] DATETIME
	)

	
	INSERT INTO [Tables] (Number) VALUES (1);
	
	INSERT INTO [Tables] (Number) VALUES (2);

	INSERT INTO [Tables] (Number) VALUES (3);
	

		INSERT INTO  [Meats] (Name, Price)
	VALUES ('Dana Eti Steyk', 54.3);

	INSERT INTO [Meats] (Name, Price)
	VALUES ('Fetuchuni Alfrodo', 20.1);

	INSERT INTO [Meats] (Name, Price)
	VALUES ('Beef Burger', 12.1);

	INSERT INTO [Meats] (Name, Price)
	VALUES ('Chose Buger', 12.1)

	INSERT INTO [Meats] (Name, Price)
	VALUES ('Can Eti Steyk', 60)
	
	INSERT INTO [Meats] (Name, Price)
	VALUES ('Margaritta Pizza', 12.1)


	INSERT INTO Orders (TablesId, MeatsId, [Date]) 
	VALUES (1, 1, DATEADD(minute, -10, GETDATE()))
	
	INSERT INTO Orders  (TablesId, MeatsId, [Date])
	VALUES (1,2, DATEADD(minute, -15, GETDATE()))

	INSERT INTO Orders (TablesId, MeatsId, [Date])
	VALUES (1,3, DATEADD(minute, -20, GETDATE()))

	INSERT INTO Orders (TablesId, MeatsId, [Date])
	VALUES (2,6, DATEADD(minute, -5, GETDATE()))

	INSERT INTO Orders (TablesId, MeatsId, [Date])
	VALUES (2,4, DATEADD(minute, -10, GETDATE()))

	INSERT INTO Orders(TablesId, MeatsId, [Date])
	VALUES (2,5, DATEADD(minute, -7, GETDATE()))

	INSERT INTO Orders(TablesId, MeatsId, [Date])
	VALUES (3,3, DATEADD(minute, -10, GETDATE()))

	INSERT INTO Orders(TablesId, MeatsId, [Date])
	VALUES (3,6, DATEADD(minute, -10, GETDATE()))


SELECT
t.id, t.number AS masa_nomresi,
COUNT(o.id) AS sifaris_sayi
FROM [Tables] t
JOIN Orders o ON o.TablesId = t.id
GROUP BY t.id, t.number
ORDER BY t.number;


SELECT
m.Id, m.Name AS yemek_adi , m.Price AS Qiymeti,
COUNT(o.Id) AS sifaris_sayi
FROM Meats m
JOIN Orders o ON o.MeatsId = m.Id
GROUP BY m.Id, m.Name, m.price
ORDER BY sifaris_sayi DESC;

SELECT
o.id, o.Date AS sifaris_vaxti,
m.name AS yemek_adi
FROM Orders o
JOIN Meats m ON m.id = o.MeatsId
ORDER BY o.Date DESC;


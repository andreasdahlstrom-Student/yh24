/*
Min inlämningsuppgift Databas 1
*/


CREATE DATABASE LitenBokhandel;
USE LitenBokhandel;

--	Skapar första tabellen Kunddata med nödvändiga attribut
CREATE TABLE Kunder ( 
	KundID INT AUTO_INCREMENT PRIMARY KEY,
    Namn VARCHAR(60) NOT NULL,
    Email VARCHAR(255) UNIQUE NOT NULL,
	Telefon VARCHAR(40) UNIQUE NOT NULL,
    Adress VARCHAR(255)	NOT NULL
);

--	Skapar tabellen Böcker
CREATE TABLE Bocker ( 
	ISBN INT AUTO_INCREMENT PRIMARY KEY,
    Titel VARCHAR(255) NOT NULL,
    Forfattare VARCHAR(255) NOT NULL,
    Lagerstatus INT NOT NULL,
	Pris DECIMAL(10,2) NOT NULL CHECK (Pris > 0)
);

 -- Skapar tabell beställningar (OBS vet ej hur man skapar orderstatus)
 CREATE TABLE Bestallningar (
    Ordernummer INT AUTO_INCREMENT PRIMARY KEY,
    KundID INT NOT NULL,
    Datum TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (KundID) REFERENCES Kunder(KundID)
    );
 
 -- Skapa tabell för orderrad
CREATE TABLE Orderrader (
    OrderradID INT AUTO_INCREMENT PRIMARY KEY,
    Ordernummer INT NOT NULL,
	ISBN INT NOT NULL,
    Antal INT NOT NULL CHECK (Antal > 0),
    Pris DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (Ordernummer) REFERENCES Bestallningar(Ordernummer),
    FOREIGN KEY (ISBN) REFERENCES Bocker(ISBN)
);

-- skapar insert to för kundtabellen

INSERT INTO Kunder (Namn, Email, Telefon, Adress) VALUES
('Andreas Dahlström', 'andreas.dahlstrom@email.com', '0723888464', 'Dahlborgsgatan 10'),
('Hanna Persson', 'hanna.persson@email.com', '0734565444', 'Borggatan 5'),
('Anna Ljungkvist', 'anna.ljungkvist@email.com', '0745444367', 'Bombayvägen 9');

select Namn from kunder;
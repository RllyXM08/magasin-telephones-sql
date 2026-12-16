CREATE DATABASE UA2_Hilqya;
GO

USE UA2_Hilqya;
GO

CREATE TABLE dbo.Clients
(
    ClientID INT PRIMARY KEY NOT NULL IDENTITY (1,1),
    Nom NVARCHAR(150) NOT NULL,
    Courriel NVARCHAR(254),
    Telephone NVARCHAR(25)
);

CREATE TABLE dbo.Telephones
(
    TelephoneID INT PRIMARY KEY NOT NULL IDENTITY (1,1),
    Marque NVARCHAR(50) NOT NULL,
    Modele NVARCHAR(100) NOT NULL,
    Stock INT NOT NULL,
    PrixCatalogue DECIMAL(10,2) NOT NULL
);

CREATE TABLE dbo.Ventes
(
    VenteID INT PRIMARY KEY NOT NULL IDENTITY (1,1),
    ClientID INT NOT NULL,
    Reference NVARCHAR(20) NOT NULL,
    Canal NVARCHAR(20) NOT NULL,
    DateVente DATE NOT NULL,
    DateLivraison DATE,
    TotalVente DECIMAL(10,2) NOT NULL,
    Statut NVARCHAR(20) NOT NULL DEFAULT 'En cours',

    FOREIGN KEY (ClientID) REFERENCES dbo.Clients(ClientID)
);

CREATE TABLE dbo.Paiements
(
    PaiementID INT PRIMARY KEY NOT NULL IDENTITY (1,1),
    VenteID INT NOT NULL,
    ModePaiement NVARCHAR(30) NOT NULL,
    DatePaiement DATE NOT NULL,
    Montant DECIMAL(10,2) NOT NULL,
    Statut NVARCHAR(20) NOT NULL,

    FOREIGN KEY (VenteID) REFERENCES dbo.Ventes(VenteID)
);

CREATE TABLE dbo.LignesVente
(
    VenteID INT NOT NULL,
    TelephoneID INT NOT NULL,
    Quantite INT NOT NULL,
    PrixUnitaire DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (VenteID, TelephoneID),
    FOREIGN KEY (VenteID) REFERENCES dbo.Ventes(VenteID),
    FOREIGN KEY (TelephoneID) REFERENCES dbo.Telephones(TelephoneID)
);
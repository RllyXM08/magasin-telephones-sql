USE UA2_Hilqya;
GO

-- Question 1 : Clients joignables par téléphone et par courriel 
-- Dans la table Clients, affichez Nom, Courriel et Telephone pour les clients dont le numéro de téléphone commence par 819 et dont le courriel 
-- se termine par @example.com. Triez les résultats par nom, de A à Z.

SELECT Nom, Courriel, Telephone FROM dbo.Clients WHERE Telephone LIKE '819%' AND Courriel LIKE '%@example.com' ORDER BY Nom ASC;

-- Question 2 : Ventes de 900 $ ou plus
-- Dans la table Ventes, affichez Reference, TotalVente, DateLivraison et Statut pour les ventes dont le total est d'au moins 900 $ et dont le statut est En cours ou Livrée. 
-- Triez les résultats par date de livraison croissante, puis par total décroissant en cas d'égalité.

SELECT Reference, TotalVente, DateLivraison, Statut FROM dbo.Ventes WHERE TotalVente >= 900 AND (Statut = 'En cours' OR Statut = 'Livrée') 
ORDER BY DateLivraison ASC, TotalVente DESC;

-- Question 3 : Paiements acceptés en octobre
-- Dans la table Paiements, affichez PaiementID, VenteID, DatePaiement et Montant pour les paiements dont le statut est Accepté et dont la date est comprise entre 
-- le 1er et le 31 octobre 2026, bornes incluses. Triez les résultats par date de paiement décroissante.

SELECT PaiementID, VenteID, DatePaiement, Montant FROM dbo.Paiements WHERE Statut = 'Accepté' AND DatePaiement BETWEEN '2026-10-01' AND '2026-10-31' ORDER BY DatePaiement DESC;

-- Question 4 : Téléphones en stock selon la marque et le prix
-- Dans la table Telephones, affichez Marque, Modele, Stock et PrixCatalogue pour les téléphones de marque Apple, Google ou Samsung dont le stock est supérieur à 0 et dont 
-- le prix catalogue se situe entre 650 $ et 1 000 $, bornes incluses. Triez les résultats par prix décroissant, puis par modèle de A à Z en cas d'égalité.

SELECT Marque, Modele, Stock, PrixCatalogue FROM dbo.Telephones WHERE (Marque = 'Apple' OR Marque = 'Google' OR Marque = 'Samsung') AND Stock > 0 AND PrixCatalogue BETWEEN 650 AND 1000
ORDER BY PrixCatalogue DESC, Modele ASC;

-- Question 5 : Lignes de vente de plusieurs téléphones
-- Dans la table LignesVente, affichez VenteID, TelephoneID, Quantite et PrixUnitaire pour les lignes dont la quantité est d'au moins 2 et dont le prix unitaire est supérieur à 0 $ 
-- et inférieur à 1 000 $. Triez les résultats par prix unitaire décroissant.

SELECT VenteID, TelephoneID, Quantite, PrixUnitaire FROM dbo.LignesVente WHERE Quantite >= 2 AND PrixUnitaire > 0 AND PrixUnitaire < 1000 ORDER BY PrixUnitaire DESC;
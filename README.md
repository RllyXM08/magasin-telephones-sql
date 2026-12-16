# Phone store – SQL Server database

SQL Server database for a phone store's sales: 5 related tables, sample data and filtering queries.
*Base de données SQL Server pour les ventes d'un magasin de téléphones.*

Individual assessment – SQL course, Collège La Cité (Computer Programming DEC).

## Tables
`Clients`, `Telephones`, `Ventes` (sales), `Paiements` (payments), `LignesVente` (sale lines).

## What it shows
- IDENTITY primary keys and 4 foreign keys
- Composite primary key on the sale-lines table
- NOT NULL, DECIMAL and DEFAULT constraints
- SELECT queries with WHERE, LIKE, BETWEEN, combined conditions and multi-column ORDER BY

## Run it
In SQL Server Management Studio, run the scripts in order:
1. `01_Creation.sql` – creates the database and the tables
2. `02_Insertion.sql` – inserts the sample data (fictional names, example.com emails, 555 numbers)
3. `03_Requetes.sql` – the queries

---
Hilqya M. Kabemba · [GitHub](https://github.com/RllyXM08)

-- Kurs „Od SQL do Data Engineera” · M7 · 7.3
-- Uprawnienia dla sa-dataform, kopia starych tabel i czysty start. Uruchamiasz raz, całość.
-- ⚠️ Tu jest mój projekt. Zanim uruchomisz: Ctrl+H, inspiring-lens-435910-m1 → ID Twojego projektu.

-- 1. role: bronze tylko do odczytu, reszta do zapisu
GRANT `roles/bigquery.dataViewer` ON SCHEMA bronze TO "serviceAccount:sa-dataform@inspiring-lens-435910-m1.iam.gserviceaccount.com";
GRANT `roles/bigquery.dataEditor` ON SCHEMA silver TO "serviceAccount:sa-dataform@inspiring-lens-435910-m1.iam.gserviceaccount.com";
GRANT `roles/bigquery.dataEditor` ON SCHEMA gold   TO "serviceAccount:sa-dataform@inspiring-lens-435910-m1.iam.gserviceaccount.com";
GRANT `roles/bigquery.dataEditor` ON SCHEMA dm     TO "serviceAccount:sa-dataform@inspiring-lens-435910-m1.iam.gserviceaccount.com";

-- 2. kopia tabel ze starego ETL, do porównania w 7.12
CREATE SCHEMA IF NOT EXISTS stary_etl OPTIONS (location = 'us-central1');
CREATE TABLE stary_etl.dim_klient           COPY silver.dim_klient;
CREATE TABLE stary_etl.dim_produkt          COPY silver.dim_produkt;
CREATE TABLE stary_etl.fakt_sprzedaz                 COPY silver.fakt_sprzedaz;
CREATE TABLE stary_etl.sprzedaz_transakcje  COPY gold.sprzedaz_transakcje;
CREATE TABLE stary_etl.sprzedaz_region_mies COPY gold.sprzedaz_region_mies;

-- 3. czysty start: te tabele zbuduje teraz Dataform
--    Kopia się nie udała? Skrypt zatrzymał się wyżej i niczego nie usunął.
DROP TABLE gold.sprzedaz_region_mies;
DROP TABLE gold.sprzedaz_transakcje;
DROP TABLE silver.fakt_sprzedaz;
DROP TABLE silver.dim_klient;
DROP TABLE silver.dim_produkt;
DROP TABLE silver.dim_data;             -- bez kopii: kalendarz jest w całości wyliczany

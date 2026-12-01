-- Add every residential/commercial URA planning area to Singapore's service areas
-- (water catchments and uninhabited islands are left out; Sentosa stands in for
-- Southern Islands). Existing areas are kept and the insert is repeatable.
-- Run with: mysql -u root -p urban_service < backend/db/migrations/027-singapore-areas.sql

USE urban_service;

INSERT INTO city_areas (city_id, area_name, status)
SELECT c.id, a.area_name, 'active'
FROM cities c
JOIN (
  SELECT 'Ang Mo Kio' AS area_name
  UNION ALL SELECT 'Bedok'
  UNION ALL SELECT 'Bishan'
  UNION ALL SELECT 'Boon Lay'
  UNION ALL SELECT 'Bukit Batok'
  UNION ALL SELECT 'Bukit Merah'
  UNION ALL SELECT 'Bukit Panjang'
  UNION ALL SELECT 'Bukit Timah'
  UNION ALL SELECT 'Changi'
  UNION ALL SELECT 'Choa Chu Kang'
  UNION ALL SELECT 'Clementi'
  UNION ALL SELECT 'Downtown Core'
  UNION ALL SELECT 'Geylang'
  UNION ALL SELECT 'Hougang'
  UNION ALL SELECT 'Jurong East'
  UNION ALL SELECT 'Jurong West'
  UNION ALL SELECT 'Kallang'
  UNION ALL SELECT 'Mandai'
  UNION ALL SELECT 'Marine Parade'
  UNION ALL SELECT 'Museum'
  UNION ALL SELECT 'Newton'
  UNION ALL SELECT 'Novena'
  UNION ALL SELECT 'Orchard'
  UNION ALL SELECT 'Outram'
  UNION ALL SELECT 'Pasir Ris'
  UNION ALL SELECT 'Paya Lebar'
  UNION ALL SELECT 'Pioneer'
  UNION ALL SELECT 'Punggol'
  UNION ALL SELECT 'Queenstown'
  UNION ALL SELECT 'River Valley'
  UNION ALL SELECT 'Rochor'
  UNION ALL SELECT 'Seletar'
  UNION ALL SELECT 'Sembawang'
  UNION ALL SELECT 'Sengkang'
  UNION ALL SELECT 'Sentosa'
  UNION ALL SELECT 'Serangoon'
  UNION ALL SELECT 'Singapore River'
  UNION ALL SELECT 'Sungei Kadut'
  UNION ALL SELECT 'Tampines'
  UNION ALL SELECT 'Tanglin'
  UNION ALL SELECT 'Tengah'
  UNION ALL SELECT 'Toa Payoh'
  UNION ALL SELECT 'Tuas'
  UNION ALL SELECT 'Woodlands'
  UNION ALL SELECT 'Yishun'
) a
WHERE c.cityName = 'Singapore'
  AND NOT EXISTS (
    SELECT 1 FROM city_areas ca WHERE ca.city_id = c.id AND ca.area_name = a.area_name
  );

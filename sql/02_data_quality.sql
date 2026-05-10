-- 01. Listar tabelas e views existentes na base de dados

SELECT name, type
FROM sqlite_master
WHERE type IN ('table', 'view');


-- 02. Ver primeiras 10 linhas da tabela original

SELECT *
FROM hotel_bookings
LIMIT 10;


-- 03. Contar total de linhas da tabela original

SELECT COUNT(*) AS total_linhas
FROM hotel_bookings;


-- 04. Ver estrutura da tabela original

PRAGMA table_info(hotel_bookings);


-- 05. Ver primeiras 10 linhas da view limpa

SELECT *
FROM v_hotel_bookings_clean
LIMIT 10;


-- 06. Verificação de qualidade dos dados

SELECT 
    COUNT(*) AS total_rows,
    SUM(CASE WHEN country IS NULL THEN 1 ELSE 0 END) AS missing_country,
    SUM(CASE WHEN children IS NULL THEN 1 ELSE 0 END) AS missing_children,
    SUM(CASE WHEN adr < 0 THEN 1 ELSE 0 END) AS negative_adr,
    SUM(CASE WHEN adults = 0 AND children = 0 AND babies = 0 THEN 1 ELSE 0 END) AS bookings_without_guests,
    SUM(CASE WHEN stays_in_weekend_nights + stays_in_week_nights = 0 THEN 1 ELSE 0 END) AS bookings_without_nights
FROM hotel_bookings;


-- 07. Confirmar total de linhas depois da limpeza

SELECT 
    COUNT(*) AS total_rows_after_cleaning
FROM v_hotel_bookings_analysis;
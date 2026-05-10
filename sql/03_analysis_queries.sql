-- 01. Total de reservas por tipo de hotel

SELECT 
    hotel,
    COUNT(*) AS total_bookings
FROM hotel_bookings
GROUP BY hotel;


-- 02. KPIs gerais da tabela original

SELECT
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(SUM(adr * (stays_in_weekend_nights + stays_in_week_nights)), 2) AS estimated_revenue
FROM hotel_bookings;


-- 03. KPIs gerais usando a view limpa

SELECT
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(SUM(estimated_revenue), 2) AS estimated_revenue
FROM v_hotel_bookings_clean;


-- 04. KPIs por tipo de hotel usando a view limpa

SELECT 
    hotel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(SUM(estimated_revenue), 2) AS estimated_revenue
FROM v_hotel_bookings_clean
GROUP BY hotel
ORDER BY total_bookings DESC;


-- 05. KPIs gerais usando a view final para análise

SELECT
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(SUM(estimated_revenue), 2) AS estimated_revenue
FROM v_hotel_bookings_analysis;


-- 06. KPIs por tipo de hotel usando a view final para análise

SELECT 
    hotel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(SUM(estimated_revenue), 2) AS estimated_revenue
FROM v_hotel_bookings_analysis
GROUP BY hotel
ORDER BY total_bookings DESC;

-- 07. Cancellation rate by lead time group

SELECT 
    CASE
        WHEN lead_time BETWEEN 0 AND 7 THEN '0-7 days'
        WHEN lead_time BETWEEN 8 AND 30 THEN '8-30 days'
        WHEN lead_time BETWEEN 31 AND 90 THEN '31-90 days'
        WHEN lead_time BETWEEN 91 AND 180 THEN '91-180 days'
        ELSE '180+ days'
    END AS lead_time_group,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate
FROM v_hotel_bookings_analysis
GROUP BY lead_time_group
ORDER BY cancellation_rate DESC;

-- 08. Estimated revenue by arrival month

SELECT 
    arrival_date_month,
    COUNT(*) AS total_bookings,
    ROUND(SUM(estimated_revenue), 2) AS estimated_revenue,
    ROUND(AVG(adr), 2) AS average_adr
FROM v_hotel_bookings_analysis
WHERE is_canceled = 0
GROUP BY arrival_date_month
ORDER BY 
    CASE arrival_date_month
        WHEN 'January' THEN 1
        WHEN 'February' THEN 2
        WHEN 'March' THEN 3
        WHEN 'April' THEN 4
        WHEN 'May' THEN 5
        WHEN 'June' THEN 6
        WHEN 'July' THEN 7
        WHEN 'August' THEN 8
        WHEN 'September' THEN 9
        WHEN 'October' THEN 10
        WHEN 'November' THEN 11
        WHEN 'December' THEN 12
    END;

--09. Cancelamentos por canal de distribuição

SELECT 
    distribution_channel,
    COUNT(*) AS total_bookings,
    SUM(is_canceled) AS canceled_bookings,
    ROUND(SUM(is_canceled) * 100.0 / COUNT(*), 2) AS cancellation_rate
FROM v_hotel_bookings_analysis
GROUP BY distribution_channel
ORDER BY cancellation_rate DESC;

-- 10. ADR médio por segmento de mercado

SELECT 
    market_segment,
    COUNT(*) AS total_bookings,
    ROUND(AVG(adr), 2) AS average_adr,
    ROUND(SUM(estimated_revenue), 2) AS estimated_revenue
FROM v_hotel_bookings_analysis
WHERE is_canceled = 0
GROUP BY market_segment
ORDER BY average_adr DESC;

--11. Top 10 países por reservas

SELECT 
    country,
    COUNT(*) AS total_bookings,
    ROUND(SUM(estimated_revenue), 2) AS estimated_revenue
FROM v_hotel_bookings_analysis
WHERE is_canceled = 0
GROUP BY country
ORDER BY total_bookings DESC
LIMIT 10;

-- 12. Final dataset for Power BI

SELECT *
FROM v_hotel_bookings_analysis;
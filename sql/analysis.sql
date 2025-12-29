SELECT
    is_canceled,
    COUNT(*) as total_bookings,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM bookings), 2) as percentage
FROM bookings
GROUP BY is_canceled;

WITH weekly_stats AS (
    SELECT
        strftime('%W', arrival_date_year || '-' ||
               CASE
                   WHEN arrival_date_month = 'January' THEN '01'
                   WHEN arrival_date_month = 'February' THEN '02'
                   WHEN arrival_date_month = 'March' THEN '03'
                   WHEN arrival_date_month = 'April' THEN '04'
                   WHEN arrival_date_month = 'May' THEN '05'
                   WHEN arrival_date_month = 'June' THEN '06'
                   WHEN arrival_date_month = 'July' THEN '07'
                   WHEN arrival_date_month = 'August' THEN '08'
                   WHEN arrival_date_month = 'September' THEN '09'
                   WHEN arrival_date_month = 'October' THEN '10'
                   WHEN arrival_date_month = 'November' THEN '11'
                   WHEN arrival_date_month = 'December' THEN '12'
               END || '-01') AS week_number,
        SUM(adr * (stays_in_weekend_nights + stays_in_week_nights)) AS total_revenue,
        COUNT(*) as total_bookings
    FROM bookings
    WHERE is_canceled = 0
    GROUP BY week_number
)
SELECT
    week_number,
    total_revenue,
    -- Calculate Previous Week's Revenue using LAG
    LAG(total_revenue) OVER (ORDER BY week_number) AS prev_week_revenue,
    -- Calculate WoW Growth %
    ROUND(
        (total_revenue - LAG(total_revenue) OVER (ORDER BY week_number)) * 100.0 /
        LAG(total_revenue) OVER (ORDER BY week_number), 2
    ) || '%' AS wow_growth
FROM weekly_stats;
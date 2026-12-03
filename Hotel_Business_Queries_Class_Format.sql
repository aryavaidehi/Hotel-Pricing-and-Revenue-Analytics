-- HOTEL PRICING AND REVENUE ANALYTICS
-- SQLite | Run after notebook section 12 populates the database.
-- Queries match the existing notebook; formatting follows the class examples.

-- ===== CHECKING THE COLUMNS =====
PRAGMA table_info(hotels);
PRAGMA table_info(bookings);

-- ===== QUESTION 01 =====
-- Which ten bookings have the highest ADR?
SELECT booking_id, adr
FROM bookings
ORDER BY adr DESC
LIMIT 10;

-- ===== QUESTION 02 =====
-- What is the average ADR for families booking at least 90 days ahead?
SELECT COUNT(*) AS bookings, ROUND(AVG(adr),2) AS mean_adr
FROM bookings
WHERE lead_time>=90 AND children>0;

-- ===== QUESTION 03 =====
-- How many bookings are associated with selected channels or the corporate segment?
SELECT market_segment, COUNT(*) AS bookings
FROM bookings
WHERE distribution_channel IN ('Direct','TA/TO') OR market_segment='Corporate'
GROUP BY market_segment;

-- ===== QUESTION 04 =====
-- How many bookings have ADR between 80 and 150?
SELECT COUNT(*) AS bookings
FROM bookings
WHERE adr BETWEEN 80 AND 150;

-- ===== QUESTION 05 =====
-- How many bookings belong to online market segments?
SELECT market_segment, COUNT(*) AS bookings
FROM bookings
WHERE market_segment LIKE '%Online%'
GROUP BY market_segment;

-- ===== QUESTION 06 =====
-- How many bookings lack a travel agent identifier?
SELECT COALESCE(CAST(agent AS TEXT),'Missing') AS agent_label, COUNT(*) AS bookings
FROM bookings
WHERE agent IS NULL
GROUP BY agent_label;

-- ===== QUESTION 07 =====
-- How are bookings distributed across ADR bands?
SELECT CASE WHEN adr<80 THEN 'Budget' WHEN adr<150 THEN 'Mid-range' ELSE 'Premium' END AS rate_band, COUNT(*) AS bookings, ROUND(AVG(adr),2) AS mean_adr
FROM bookings
GROUP BY rate_band;

-- ===== QUESTION 08 =====
-- What are the overall booking count, estimated booked value and ADR statistics?
SELECT COUNT(*) AS bookings, ROUND(SUM(adr*total_nights),2) AS estimated_booked_value, ROUND(AVG(adr),2) AS mean_adr, MIN(adr), MAX(adr)
FROM bookings;

-- ===== QUESTION 09 =====
-- Which market segments have the highest mean ADR?
SELECT market_segment, COUNT(*) AS bookings, ROUND(AVG(adr),2) AS mean_adr
FROM bookings
GROUP BY market_segment
ORDER BY mean_adr DESC;

-- ===== QUESTION 10 =====
-- What are the average rates for segments with at least 1,000 bookings?
SELECT market_segment, COUNT(*) AS bookings, ROUND(AVG(adr),2) AS mean_adr
FROM bookings
GROUP BY market_segment
HAVING COUNT(*)>=1000;

-- ===== QUESTION 11 =====
-- How does average ADR differ by hotel type?
SELECT h.hotel, COUNT(*) AS bookings, ROUND(AVG(b.adr),2) AS mean_adr
FROM bookings b
INNER JOIN hotels h ON b.hotel_id=h.hotel_id
GROUP BY h.hotel;

-- ===== QUESTION 12 =====
-- How many bookings are linked to each hotel type?
SELECT h.hotel, COUNT(b.booking_id) AS bookings
FROM hotels h
LEFT JOIN bookings b ON h.hotel_id=b.hotel_id
GROUP BY h.hotel;

-- ===== QUESTION 13 =====
-- How does average ADR vary by lead-time band and hotel type?
SELECT h.hotel, CASE WHEN b.lead_time<30 THEN '0-29 days' WHEN b.lead_time<90 THEN '30-89 days' ELSE '90+ days' END AS lead_band, COUNT(*) AS bookings, ROUND(AVG(b.adr),2) AS mean_adr
FROM bookings b
JOIN hotels h ON b.hotel_id=h.hotel_id
GROUP BY h.hotel,lead_band;

-- ===== QUESTION 14 =====
-- How does average ADR vary by arrival month and hotel type?
SELECT h.hotel, b.arrival_date_month AS month, ROUND(AVG(b.adr),2) AS mean_adr
FROM bookings b
JOIN hotels h ON b.hotel_id=h.hotel_id
GROUP BY h.hotel,month;


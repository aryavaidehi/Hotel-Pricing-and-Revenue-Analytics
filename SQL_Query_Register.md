# SQL query register — Hotel Pricing and Revenue Analytics

Based on saved outputs from the executed Colab notebook (118,559 cleaned bookings). ADR is expressed in euros. These are descriptive associations, not causal effects. The output tables below reproduce the saved CSV results.

## Query 01 — Which ten bookings have the highest ADR?

**SQL skill:** ORDER BY, LIMIT  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 9 (question heading).

**Output summary:** Highest retained ADR is €510; the top ten range from €392 to €510.

**Business interpretation:** Review these high-rate bookings as examples of premium pricing, not necessarily profitable bookings.

| booking_id | adr |
| --- | --- |
| 110599 | 510.0 |
| 14992 | 508.0 |
| 103183 | 451.5 |
| 13059 | 450.0 |
| 13308 | 437.0 |
| 38764 | 426.25 |
| 39175 | 402.0 |
| 38727 | 397.38 |
| 13240 | 392.0 |
| 39125 | 392.0 |

## Query 02 — What is the average ADR for families booking at least 90 days ahead?

**SQL skill:** WHERE, AND, COUNT, AVG, ROUND  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 16 (question heading).

**Output summary:** 3,433 bookings with children and at least 90 days lead time average €159.23.

**Business interpretation:** Investigate advance family-booking packages; compare against other guests before changing prices.

| bookings | mean_adr |
| --- | --- |
| 3433 | 159.23 |

## Query 03 — How many bookings are associated with selected channels or the corporate segment?

**SQL skill:** IN, OR, GROUP BY  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 22 (question heading).

**Output summary:** Online TA contributes 55,941 matching bookings, the largest segment in this filtered result.

**Business interpretation:** Prioritise analysis of online intermediaries; this filtered count is not total segment demand.

| market_segment | bookings |
| --- | --- |
| Aviation | 10 |
| Complementary | 635 |
| Corporate | 5231 |
| Direct | 12358 |
| Groups | 18545 |
| Offline TA/TO | 23792 |
| Online TA | 55941 |

## Query 04 — How many bookings have ADR between 80 and 150?

**SQL skill:** BETWEEN, COUNT  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 29 (question heading).

**Output summary:** 61,376 bookings have ADR between €80 and €150 inclusive.

**Business interpretation:** Use this range to explore mainstream pricing tiers.

| bookings |
| --- |
| 61376 |

## Query 05 — How many bookings belong to online market segments?

**SQL skill:** LIKE, GROUP BY  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 35 (question heading).

**Output summary:** 56,128 bookings belong to Online TA.

**Business interpretation:** Assess online channel pricing and distribution costs separately.

| market_segment | bookings |
| --- | --- |
| Online TA | 56128 |

## Query 06 — How many bookings lack a travel agent identifier?

**SQL skill:** IS NULL, COALESCE, CAST  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 42 (question heading).

**Output summary:** 16,077 bookings lack an agent identifier.

**Business interpretation:** Check whether absent IDs represent direct bookings or incomplete data; do not assume an error.

| agent_label | bookings |
| --- | --- |
| Missing | 16077 |

## Query 07 — How are bookings distributed across ADR bands?

**SQL skill:** CASE WHEN, GROUP BY  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 49 (question heading).

**Output summary:** Budget: 40,679; mid-range: 60,997; premium: 16,883.

**Business interpretation:** The mid-range band is largest; evaluate inventory and offers by rate tier.

| rate_band | bookings | mean_adr |
| --- | --- | --- |
| Budget | 40679 | 58.05 |
| Mid-range | 60997 | 107.96 |
| Premium | 16883 | 189.77 |

## Query 08 — What are the overall booking count, estimated booked value and ADR statistics?

**SQL skill:** COUNT, SUM, AVG, MIN, MAX  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 55 (question heading).

**Output summary:** 118,559 bookings; mean ADR €102.48; estimated booked value €42,708,205.65.

**Business interpretation:** Use booked value for planning only; it includes reservations that may not realise revenue.

| bookings | estimated_booked_value | mean_adr | MIN(adr) | MAX(adr) |
| --- | --- | --- | --- | --- |
| 118559 | 42708205.65 | 102.48 | 0.0 | 510.0 |

## Query 09 — Which market segments have the highest mean ADR?

**SQL skill:** GROUP BY, ORDER BY  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 60 (question heading).

**Output summary:** Online TA averages €117.90, direct €116.88; complementary averages €3.00.

**Business interpretation:** Compare channel costs and booking mix before judging channel profitability.

| market_segment | bookings | mean_adr |
| --- | --- | --- |
| Online TA | 56128 | 117.9 |
| Direct | 12448 | 116.88 |
| Aviation | 231 | 102.74 |
| Offline TA/TO | 24048 | 87.74 |
| Groups | 19758 | 79.69 |
| Corporate | 5231 | 70.21 |
| Complementary | 715 | 3.0 |

## Query 10 — What are the average rates for segments with at least 1,000 bookings?

**SQL skill:** GROUP BY, HAVING  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 67 (question heading).

**Output summary:** Five segments have at least 1,000 bookings; Online TA has the highest mean ADR among them.

**Business interpretation:** Focus segment comparisons on substantial groups while retaining awareness of smaller segments.

| market_segment | bookings | mean_adr |
| --- | --- | --- |
| Corporate | 5231 | 70.21 |
| Direct | 12448 | 116.88 |
| Groups | 19758 | 79.69 |
| Offline TA/TO | 24048 | 87.74 |
| Online TA | 56128 | 117.9 |

## Query 11 — How does average ADR differ by hotel type?

**SQL skill:** INNER JOIN, GROUP BY  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 74 (question heading).

**Output summary:** City Hotel averages €105.79; Resort Hotel €95.90.

**Business interpretation:** Consider differentiated pricing by hotel type, accounting for seasonal and customer mix.

| hotel | bookings | mean_adr |
| --- | --- | --- |
| City Hotel | 78894 | 105.79 |
| Resort Hotel | 39665 | 95.9 |

## Query 12 — How many bookings are linked to each hotel type?

**SQL skill:** LEFT JOIN, COUNT  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 81 (question heading).

**Output summary:** 78,894 city and 39,665 resort bookings; the sum equals 118,559.

**Business interpretation:** Check booking linkage and compare volume by hotel type.

| hotel | bookings |
| --- | --- |
| City Hotel | 78894 |
| Resort Hotel | 39665 |

## Query 13 — How does average ADR vary by lead-time band and hotel type?

**SQL skill:** JOIN, CASE WHEN, GROUP BY  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 88 (question heading).

**Output summary:** City ADR declines across lead-time bands (€109.33 to €102.52); resort ADR peaks at €105.19 for 30–89 days.

**Business interpretation:** Consider hotel-specific advance booking strategies; these are unadjusted averages.

| hotel | lead_band | bookings | mean_adr |
| --- | --- | --- | --- |
| City Hotel | 0-29 days | 22585 | 109.33 |
| City Hotel | 30-89 days | 20982 | 107.5 |
| City Hotel | 90+ days | 35327 | 102.52 |
| Resort Hotel | 0-29 days | 14852 | 86.48 |
| Resort Hotel | 30-89 days | 8817 | 105.19 |
| Resort Hotel | 90+ days | 15996 | 99.52 |

## Query 14 — How does average ADR vary by arrival month and hotel type?

**SQL skill:** JOIN, GROUP BY; SQL-to-Python  
**Source:** `Hotel_Business_Queries_Class_Format.sql`, line 95 (question heading).

**Output summary:** Resort ADR peaks in August (€188.10) and is lowest in November (€48.96); city peaks in May (€122.32).

**Business interpretation:** Develop separate seasonal pricing plans and use the monthly output for a Python chart.

| hotel | month | mean_adr |
| --- | --- | --- |
| City Hotel | April | 111.56 |
| City Hotel | August | 115.09 |
| City Hotel | December | 89.58 |
| City Hotel | February | 85.9 |
| City Hotel | January | 83.16 |
| City Hotel | July | 111.18 |
| City Hotel | June | 119.35 |
| City Hotel | March | 92.48 |
| City Hotel | May | 122.32 |
| City Hotel | November | 88.93 |
| City Hotel | October | 100.65 |
| City Hotel | September | 110.34 |
| Resort Hotel | April | 78.33 |
| Resort Hotel | August | 188.1 |
| Resort Hotel | December | 70.46 |
| Resort Hotel | February | 55.57 |
| Resort Hotel | January | 50.24 |
| Resort Hotel | July | 156.59 |
| Resort Hotel | June | 111.47 |
| Resort Hotel | March | 58.08 |
| Resort Hotel | May | 79.63 |
| Resort Hotel | November | 48.96 |
| Resort Hotel | October | 62.89 |
| Resort Hotel | September | 93.49 |

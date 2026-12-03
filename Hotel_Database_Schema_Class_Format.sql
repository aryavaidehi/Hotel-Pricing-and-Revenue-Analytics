-- ===== SETUP: HOTEL BOOKING DATABASE =====
-- Schema matching section 12 of Hotel_Pricing_Analytics.ipynb.
-- The notebook populates these tables from cleaned booking data.
PRAGMA foreign_keys = ON;
CREATE TABLE hotels (hotel_id INTEGER PRIMARY KEY, hotel TEXT UNIQUE);
CREATE TABLE bookings (
    "booking_id" INTEGER PRIMARY KEY,
    "hotel_id" INTEGER,
    "is_canceled" INTEGER,
    "lead_time" INTEGER,
    "arrival_date_year" INTEGER,
    "arrival_date_month" TEXT,
    "arrival_date_week_number" INTEGER,
    "arrival_date_day_of_month" INTEGER,
    "stays_in_weekend_nights" INTEGER,
    "stays_in_week_nights" INTEGER,
    "adults" INTEGER,
    "children" REAL,
    "babies" INTEGER,
    "meal" TEXT,
    "country" TEXT,
    "market_segment" TEXT,
    "distribution_channel" TEXT,
    "is_repeated_guest" INTEGER,
    "previous_cancellations" INTEGER,
    "previous_bookings_not_canceled" INTEGER,
    "reserved_room_type" TEXT,
    "assigned_room_type" TEXT,
    "booking_changes" INTEGER,
    "deposit_type" TEXT,
    "agent" REAL,
    "company" REAL,
    "days_in_waiting_list" INTEGER,
    "customer_type" TEXT,
    "adr" REAL,
    "required_car_parking_spaces" INTEGER,
    "total_of_special_requests" INTEGER,
    "reservation_status" TEXT,
    "reservation_status_date" TEXT,
    "total_nights" INTEGER,
    "total_guests" REAL,
    "arrival_date" TEXT,
    FOREIGN KEY (hotel_id) REFERENCES hotels(hotel_id)
);

-- ===== CHECKING THE COLUMNS =====
PRAGMA table_info(hotels);
PRAGMA table_info(bookings);

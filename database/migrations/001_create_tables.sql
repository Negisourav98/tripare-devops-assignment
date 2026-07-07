-- Create hotel_bookings table
CREATE TABLE IF NOT EXISTS hotel_bookings (
    id UUID PRIMARY KEY,
    org_id UUID NOT NULL,
    hotel_id VARCHAR(100) NOT NULL,
    city VARCHAR(100) NOT NULL,
    checkin_date DATE NOT NULL,
    checkout_date DATE NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    status VARCHAR(50) NOT NULL,
    created_at TIMESTAMP NOT NULL
);

-- Create booking_events table
CREATE TABLE IF NOT EXISTS booking_events (
    id BIGSERIAL PRIMARY KEY,
    booking_id UUID NOT NULL,
    event_type VARCHAR(100) NOT NULL,
    payload JSONB,
    created_at TIMESTAMP NOT NULL,

    CONSTRAINT fk_booking
        FOREIGN KEY (booking_id)
        REFERENCES hotel_bookings(id)
        ON DELETE CASCADE
);

-- Indexes

CREATE INDEX idx_hotel_bookings_org_id
ON hotel_bookings(org_id);

CREATE INDEX idx_hotel_bookings_city
ON hotel_bookings(city);

CREATE INDEX idx_hotel_bookings_status
ON hotel_bookings(status);

CREATE INDEX idx_hotel_bookings_created_at
ON hotel_bookings(created_at);

CREATE INDEX idx_booking_events_booking_id
ON booking_events(booking_id);

CREATE INDEX idx_booking_events_event_type
ON booking_events(event_type);

CREATE INDEX idx_booking_events_created_at
ON booking_events(created_at);
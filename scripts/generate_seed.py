import uuid
import random
import json
from datetime import datetime, timedelta
from faker import Faker

fake = Faker()

BOOKINGS = 100

cities = [
    "Hyderabad",
    "Bengaluru",
    "Mumbai",
    "Delhi",
    "Pune",
    "Chennai",
    "Kolkata",
    "Goa",
    "Jaipur",
    "Ahmedabad"
]

statuses = [
    "CONFIRMED",
    "PENDING",
    "CANCELLED",
    "COMPLETED"
]

event_types = [
    "BOOKING_CREATED",
    "PAYMENT_SUCCESS",
    "PAYMENT_FAILED",
    "CHECK_IN",
    "CHECK_OUT",
    "CANCELLED"
]

hotel_ids = [f"HOTEL-{i:03}" for i in range(1, 21)]

org_ids = [str(uuid.uuid4()) for _ in range(5)]

output_file = "database/seed/seed.sql"

with open(output_file, "w", encoding="utf-8") as f:

    f.write("-- Auto Generated Seed Data\n\n")

    booking_records = []

    for _ in range(BOOKINGS):

        booking_id = str(uuid.uuid4())
        # booking_ids.append(booking_id)

        org_id = random.choice(org_ids)
        hotel = random.choice(hotel_ids)
        city = random.choice(cities)

        checkin = fake.date_between(start_date="-60d", end_date="+30d")
        checkout = checkin + timedelta(days=random.randint(1, 7))

        amount = round(random.uniform(1500, 25000), 2)

        status = random.choice(statuses)

        created = fake.date_time_between(
            start_date="-90d",
            end_date="now"
        )
        booking_records.append(
            {
                "booking_id": booking_id,
                "status": status,
                "created": created
            }
        )


        f.write(
            f"""INSERT INTO hotel_bookings
(id, org_id, hotel_id, city,
checkin_date, checkout_date,
amount, status, created_at)

VALUES (

'{booking_id}',

'{org_id}',

'{hotel}',

'{city}',

'{checkin}',

'{checkout}',

{amount},

'{status}',

'{created}'

);

"""
        )

    # Generate events for each booking
    f.write("\n-- Booking Events\n\n")

    for booking in booking_records:

        booking_id = booking["booking_id"]

        created = booking["created"]

        number_of_events = random.randint(2, 4)

        selected_events = random.sample(event_types, number_of_events)

        for event in selected_events:

            payload = {
                "source": random.choice(["web", "mobile", "api"]),
                "performed_by": random.choice(
                    ["customer", "system", "admin"]
                ),
                "status": booking["status"]
            }

            event_time = created + timedelta(
                minutes=random.randint(5, 500)
            )

            f.write(
                f"""INSERT INTO booking_events
    (booking_id, event_type, payload, created_at)

VALUES (

'{booking_id}',

'{event}',

'{json.dumps(payload)}',

'{event_time}'

);

"""
        )
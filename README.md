# EventHive (Event Management & Ticket Booking Database)

## Project Overview

EventHive is a PostgreSQL database project for managing events and ticket bookings.

It stores users, events, and bookings. It also helps organizers find events that have never received a booking and check how many tickets have been sold and how much revenue each popular event has earned.

This project focuses on database design, table relationships, constraints, and writing SQL queries using JOIN, NOT EXISTS, WHERE, GROUP BY, HAVING, COUNT, and SUM.

---

## Design Considerations

- The database has three tables: users, events, and bookings.
- A user can be an attendee or an organizer. The default role is attendee.
- An organizer can create multiple events, but each event belongs to only one organizer.
- Both attendees and organizers can book tickets, but organizers cannot book their own events.
- One user can book the same event more than once.
- The `bookings` table connects users and events and represents their many-to-many attendance relationship.
- Event titles are not unique because different organizers can create events with the same title.
- Every event starts with all its seats available. Available seats cannot be negative or greater than the total seats.
- Event prices can be zero, but cannot be negative. Monetary values use two decimal places.
- A booking stores the total price at the time of booking. Later changes to the event price do not affect previous bookings.
- Confirmed bookings reduce available seats. Cancelled bookings restore those seats but remain in the booking history.
- Cancelled bookings are excluded from ticket sales and revenue reports.
- Passwords are stored as hashed values, never as plain text.
- All three tables have automatically populated `created_at` and `updated_at` timestamps.
- SQL keywords are written in UPPERCASE, and table aliases are used to make queries easier to read.

---

## Database Tables

### Users Table

Stores information about people using the platform.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `name` (required)
- `email` (Unique, required)
- `password` (required, hashed)
- `role` (attendee or organizer, default attendee)
- `created_at`, `updated_at`

### Events Table

Stores all events created by organizers.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `title` (required, not unique)
- `description` (required)
- `category` (required)
- `date` (required, date and time)
- `location` (required)
- `total_seats` (greater than 0)
- `available_seats` (between 0 and total_seats)
- `price` (0 or more, two decimal places)
- `organizer_id` (Foreign Key referencing Users)
- `created_at`, `updated_at`

### Bookings Table

Stores ticket bookings and connects users with events.

**Attributes:**

- `id` (Primary Key, auto-generated)
- `event_id` (Foreign Key referencing Events)
- `attendee_id` (Foreign Key referencing Users)
- `tickets_booked` (at least 1)
- `total_price` (0 or more, two decimal places, fixed at booking time)
- `status` (confirmed or cancelled, default confirmed)
- `created_at`, `updated_at`

---

## Table Relationships

| Relationship | Forward | Reverse | Meaning |
|---|---|---|---|
| User → Events (organizer) | 1:N | N:1 | An organizer can create multiple events. Each event belongs to one organizer. |
| User → Bookings | 1:N | N:1 | A user can make multiple bookings. Each booking belongs to one user. |
| Event → Bookings | 1:N | N:1 | An event can have multiple bookings. Each booking belongs to one event. |
| Users ↔ Events (attendance) | M:N | M:N | A user can attend multiple events, and an event can have multiple attendees. The bookings table connects them. |

---

## ERD

[EventHive Database Design]

The ERD shows the three tables, their primary and foreign keys, and the relationships between them.

---

## queries.sql Explanation

All four queries are written in the `queries.sql` file in the required order. Each query is labelled with a comment.

### Query 1: INNER JOIN – Booking History

**Requirement:**  
Show every booking with the attendee's name, event title, ticket quantity, original booking total, and booking status.

**Explanation:**  
The bookings table is joined with users and events using INNER JOIN. This connects each booking with its attendee and event details.

Both confirmed and cancelled bookings are included because the query does not filter by booking status.

The results are ordered by booking ID from lowest to highest.

### Query 2: NOT EXISTS – Events with No Booking History

**Requirement:**  
Find events that have never received a booking.

**Explanation:**  
For each event, NOT EXISTS checks whether any booking is available for that event.

Only events without any booking record are returned.

An event with only cancelled bookings is not included because it still has booking history.

The results are ordered by event ID in ascending order.

### Query 3: WHERE – Available Tech Events

**Requirement:**  
Find tech events that have available seats and start on or after 1 February 2027 at 09:00 in Dhaka.

**Explanation:**  
The WHERE clause filters events using three conditions:

- The event category must be tech.
- At least one seat must be available.
- The event date must be on or after the given date and time.

AND is used to combine these conditions.

The results are sorted by event date first, then by event ID, both in ascending order.

### Query 4: GROUP BY and HAVING – Ticket Sales and Revenue

**Requirement:**  
Find events with more than two confirmed bookings and show their booking count, total tickets sold, and revenue.

**Explanation:**  
WHERE filters out cancelled bookings before grouping, so only confirmed bookings are counted.

GROUP BY groups the bookings by event ID and title. This keeps events with the same title separate.

COUNT calculates the number of confirmed bookings, while SUM calculates the total tickets sold and revenue.

HAVING keeps only events with more than two confirmed bookings.

Finally, the results are sorted by revenue from highest to lowest. If two events have the same revenue, the event with the smaller ID appears first.

---

## Key Features

- Three related tables with proper primary keys and foreign keys.
- Many-to-many attendance relationship using the bookings table.
- Data validation through constraints and default values.
- Booking totals stored at the time of booking.
- Seat availability updated when bookings are confirmed or cancelled.
- Cancelled bookings preserved in booking history.
- Four PostgreSQL queries covering joins, existence checks, filtering, and aggregation.
- Revenue calculated using confirmed bookings only.

---

## Viva Video

**Video submission link:** 

The video covers the four required topics:

1. Primary Keys
2. Foreign Keys
3. WHERE vs HAVING
4. INNER JOIN vs LEFT JOIN

---

## Conclusion

EventHive demonstrates how a simple event management system can be designed using PostgreSQL. It covers database relationships, data validation, ticket booking rules, and useful SQL reports for understanding event activity and revenue.
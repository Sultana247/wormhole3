-- query 1
-- return the booking history including cancelled bookings order by booking id 
-- INNER JOIN joins all the three tables and retrieve required information
SELECT
  b.id AS booking_id,
  u.name AS attendee_name,
  event_id,
  e.title AS event_title,
  tickets_booked,
  total_price,
  status
FROM
  bookings AS b
  INNER JOIN users AS u ON b.attendee_id = u.id
  INNER JOIN events AS e ON b.event_id = e.id
ORDER BY
  b.id ASC;


-- query 2
-- find events that have never receive a booking (exclude cancelled booking)
-- NOT EXISTS remove all the existing records and retrieve records that does not have matched values
SELECT
  e.id AS event_id,
  title,
  category
FROM
  events AS e
WHERE
  NOT EXISTS (
    SELECT
      event_id
    FROM
      bookings
    WHERE
      event_id = e.id
  );


-- query 3
-- find available tech events that have at least one available seat and start on 2027-02-01 09:00:00+06
-- WHERE clause filter records based on condition and order by sort records
SELECT
  id AS event_id,
  title,
  available_seats,
  price
FROM
  events
WHERE
  category = 'tech'
  AND available_seats >= 1
  AND date >= '2027-02-01 09:00:00+06'
ORDER BY
  date ASC,
  id ASC;


-- query 4
-- report only events with more than two confirmed bookings along with ticket sales and revenue
-- WHERE filters records based on condition, inner join joins bookings and events to retrive event title
-- GROUP BY groups records based on event_id and HAVING filters after grouping who has more than 2 confirmed bookings
-- SUM aggregate function find the total tickets sold, total price and COUNT find total count of confirmed tickets

SELECT
  b.event_id,
  e.title,
  count(b.event_id) AS confirmed_bookings,
  sum(b.tickets_booked) AS tickets_sold,
  sum(b.total_price) AS revenue
FROM
  bookings AS b
  INNER JOIN events AS e ON b.event_id = e.id
WHERE
  status = 'confirmed'
GROUP BY
  b.event_id,
  e.title
HAVING
  count(b.event_id) > 2
ORDER BY
  revenue DESC,
  event_id ASC;
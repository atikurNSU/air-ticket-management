-- Tables for Air Ticket Management. server.js runs this file when it starts.
CREATE TABLE IF NOT EXISTS last_search (
  id         INTEGER PRIMARY KEY CHECK (id = 1),
  from_city  TEXT NOT NULL,
  to_city    TEXT NOT NULL,
  day        TEXT NOT NULL,
  passengers INTEGER NOT NULL CHECK (passengers BETWEEN 1 AND 4)
);
CREATE TABLE IF NOT EXISTS bookings (
  id        TEXT PRIMARY KEY,
  pnr       TEXT NOT NULL UNIQUE,
  active    INTEGER NOT NULL CHECK (active IN (0, 1)),   -- 0 after cancelling
  flight_no TEXT NOT NULL,
  airline   TEXT NOT NULL,
  from_city TEXT NOT NULL,
  to_city   TEXT NOT NULL,
  day       TEXT NOT NULL,
  departs   INTEGER NOT NULL,                            -- minutes after midnight
  arrives   INTEGER NOT NULL,
  minutes   INTEGER NOT NULL,
  fare      REAL NOT NULL CHECK (fare >= 0),
  CHECK (from_city <> to_city)
);
CREATE TABLE IF NOT EXISTS passengers (
  booking_id TEXT NOT NULL REFERENCES bookings(id) ON DELETE CASCADE,
  position   INTEGER NOT NULL,
  name       TEXT NOT NULL CHECK (name <> ''),
  seat       TEXT NOT NULL,
  PRIMARY KEY (booking_id, position),
  UNIQUE (booking_id, seat)
);
CREATE TRIGGER IF NOT EXISTS no_seat_sold_twice BEFORE INSERT ON passengers
WHEN EXISTS (
  SELECT 1 FROM bookings mine JOIN bookings b ON b.flight_no = mine.flight_no AND b.day = mine.day AND b.active = 1 AND b.id <> mine.id
    JOIN passengers p ON p.booking_id = b.id
  WHERE mine.id = NEW.booking_id AND mine.active = 1 AND p.seat = NEW.seat)
BEGIN SELECT RAISE(ABORT, 'That seat is already taken'); END;

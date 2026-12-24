/* Moves the app's data between the page and the tables in schema.sql. */
module.exports = {
  port: 3007,
  page: 'air.js',
  tables: ['passengers', 'bookings', 'last_search'],   // emptied in this order before each save
  load(all) {
    const [q] = all('SELECT * FROM last_search');
    return {
      q: { from: q.from_city, to: q.to_city, date: q.day, n: q.passengers },
      bk: all('SELECT * FROM bookings ORDER BY rowid').map(b => {
        const p = all('SELECT name, seat FROM passengers WHERE booking_id = ? ORDER BY position', b.id);
        return { id: b.id, pnr: b.pnr, ok: !!b.active, from: b.from_city, to: b.to_city, date: b.day, no: b.flight_no, al: b.airline, dep: b.departs, arr: b.arrives, mins: b.minutes, price: b.fare, seats: p.map(x => x.seat), names: p.map(x => x.name) };
      })
    };
  },
  store(add, s) {
    add('last_search', { id: 1, from_city: s.q.from, to_city: s.q.to, day: s.q.date, passengers: s.q.n });
    s.bk.forEach(b => {
      add('bookings', { id: b.id, pnr: b.pnr, active: b.ok, flight_no: b.no, airline: b.al, from_city: b.from, to_city: b.to, day: b.date, departs: b.dep, arrives: b.arr, minutes: b.mins, fare: b.price });
      b.names.forEach((name, position) => add('passengers', { booking_id: b.id, position, name, seat: b.seats[position] }));
    });
  }
};

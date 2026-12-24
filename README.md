# Air Ticket Management

Search flights, choose seats and get a boarding pass.

![Preview](preview.webp)

## Features

- Flights between seven cities, sorted by time or price
- Seat map with taken and extra-legroom seats
- Up to four passengers in one booking
- Boarding passes, and cancelling that frees the seats

## Run it

You need [Node.js](https://nodejs.org) 22.13 or newer. There are no packages to install.

```
git clone https://github.com/atikurNSU/air-ticket-management.git
cd air-ticket-management
npm start
```

Then open http://localhost:3007. The app starts with sample data. **Reset demo** at the bottom of the page brings it back.

If you open `index.html` without the server, the app still works but saves in the browser instead of the database.

## Database

The data is saved in a SQLite file, `data/app.db`, which is made the first time you start the app. It is not part of this repository.

- `last_search`: the last search, so it is there next time
- `bookings`: flight, day, fare and PNR
- `passengers`: names and seats. A trigger stops the same seat being sold twice

The page sends its data to `/api/state` after each change, and the server saves it to these tables in one transaction. `meta` holds a version number, so an old tab cannot overwrite newer data. The app has one shared set of data and no user accounts, and the server only answers on your own computer.

## Files

- `index.html`, `air.js`: the page, its screens and logic
- `kit.js`, `kit.css`: helpers and base styles
- `server.js`: the web server and API
- `schema.sql`, `db.js`: the tables, and the code that reads and writes them
- `test/`: tests, run with `npm test`

## About

Owner: [atikurNSU](https://github.com/atikurNSU)

Airlines, flights and prices are made up. These are not real tickets. The flight list is worked out in `air.js`, not stored.

## License

[MIT](LICENSE)

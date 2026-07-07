# House Hunt 🏡

A mobile-first, bilingual (English 🇬🇧 / Czech 🇨🇿) house-hunting app for Karl & Martin to compare rental homes around Brno and Prague.

The whole app is a single self-contained `index.html` — no build step, no backend. All data is stored locally in the browser (`localStorage`) and can be shared between people via a share link, or JSON export/import.

## Features

- **Swipe view** — Tinder-style deck: swipe right to shortlist, left to pass, tap ⓘ for details (with an undo).
- **Browse view** — Airbnb-style card grid with status filters.
- **Compare view** — spreadsheet-style grid with tap-to-score weighted criteria.
- **Board view** — Kanban pipeline (To see → Seen → Shortlist → Closing → Rejected) with drag & drop.
- **Bilingual** — full EN/CZ localization of the whole UI *and* the seed listing content. Toggle in the header; the choice is remembered.
- **Per-person notes** — separate Karl and Martin note tabs on every listing.
- **Weighted scoring** — rate each place 1–5 on configurable criteria; get a score out of 100.
- **Reset & remove** — reset everything back to the original list, or delete individual listings.
- **Responsive** — designed for mobile first, works great on tablet and desktop.

## Run it

Just open `index.html` in a browser, or serve the folder:

```bash
python3 -m http.server 8000
# then visit http://localhost:8000/index.html
```

## Sharing between Karl & Martin

Use **Share** to copy a link that encodes the current list, or **Export/Import** to move the data as a JSON file.

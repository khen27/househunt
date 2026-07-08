# House Hunt 🏡

A mobile-first, bilingual (English 🇬🇧 / Czech 🇨🇿) house-hunting app for Karl & Martin to compare rental homes around Brno and Prague.

The whole app is a single self-contained `index.html` — no build step. It works fully offline using the browser (`localStorage`), and optionally syncs live between Karl & Martin via Supabase (cloud database + photo storage).

## Features

- **Swipe view** — Tinder-style deck: swipe right to shortlist, left to pass, tap ⓘ for details (with an undo).
- **Browse view** — Airbnb-style card grid with status filters.
- **Compare view** — spreadsheet-style grid with tap-to-score weighted criteria.
- **Board view** — Kanban pipeline (To see → Seen → Shortlist → Closing → Rejected) with drag & drop.
- **Bilingual** — full EN/CZ localization of the whole UI *and* the seed listing content. Toggle in the header; the choice is remembered.
- **Light & dark themes** — a polished dark mode with a header toggle (🌙 / ☀️); remembers your choice and respects your system preference by default.
- **Live cloud sync (optional)** — via Supabase, notes/photos/scores sync in real time between devices. Works offline-first and falls back to local-only if the cloud isn't configured. A header pill shows sync status.
- **Photo capture** — take photos at a viewing (or pick from the gallery); images are compressed in-browser and uploaded to cloud storage (or stored locally when offline).
- **Notes feed (comments)** — each listing has an Instagram-style feed instead of a plain notebox:
  - Post comments tagged as **Karl or Martin** (with profile-photo avatars), each timestamped.
  - **Like & react** — tap the heart (or **double-tap a post** for the heart-burst animation), plus ❤️ 👍 ❓ 😅 reactions via the reaction picker, with a "liked by" line.
  - **Threaded replies** — reply directly under any post.
  - **Photos & videos in-thread** — attach media to a comment; images open in the lightbox, videos play inline.
  - **Recap** — an auto-generated high-level summary per listing (counts per person, latest, most-reacted, open questions), plus a global **Notes recap** across all listings from the menu.
- **Identity & badges** — pick who you are (Karl / Martin) on each device via the header avatar; comments, reactions and card badges show who did what.
- **Copy to clipboard** — one-tap copy of a listing's link (on cards and in the edit form).
- **"Reached out?" checkboxes** — mark each place as contacted by email and/or call, shown as badges on the cards and board.
- **Weighted scoring** — rate each place 1–5 on configurable criteria; get a score out of 100.
- **Reset & remove** — reset everything back to the original list, or delete individual listings.
- **Responsive** — designed for mobile first, works great on tablet and desktop.

## Run it

Just open `index.html` in a browser, or serve the folder:

```bash
python3 -m http.server 8000
# then visit http://localhost:8000/index.html
```

## Cloud sync setup (one time)

1. Create a free project at [supabase.com](https://supabase.com).
2. Open **SQL Editor → New query**, paste the contents of [`supabase-setup.sql`](./supabase-setup.sql), and **Run**.
3. Put your project URL + publishable key in the `SUPA_URL` / `SUPA_KEY` constants near the top of the `<script>` in `index.html`.

Until that's done (or if you're offline), the app runs in local-only mode automatically.

## Sharing between Karl & Martin

Use **Share** to copy a link. With cloud enabled it shares a live "space" link (real-time sync); offline it encodes the current list in the link. **Export/Import** still works for moving data as a JSON file.

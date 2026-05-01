# Ontario Leaflet Distribution Tracker

A real-time shared map for tracking leaflet distribution across Ontario. Built for field teams — works on phone and laptop, no app install needed.

## Features

- **Live map** — Google Maps centred on Ontario
- **Real-time sync** — all team members see the same map update instantly
- **Draw streets** — trace roads and assign them to teams
- **Draw zones** — outline neighbourhoods or areas
- **Drop pins** — mark specific locations (corners, markets, workplaces)
- **Status tracking** — Planned → In Progress → Done
- **Team colour coding** — each team gets a distinct colour
- **Share link** — one URL gives your whole team instant access, no login needed
- **Export / Import** — backup your data as JSON

## Setup

### 1. Create a Supabase project (free)

Go to [supabase.com](https://supabase.com) and create a free project.

### 2. Run the database setup

In your Supabase dashboard → SQL Editor, paste and run the contents of `supabase-setup.sql`.

### 3. Get your credentials

- **Supabase URL** — Dashboard → Project Settings → API → Project URL
- **Supabase Anon Key** — Dashboard → Project Settings → API → anon public key
- **Google Maps API Key** — [console.cloud.google.com](https://console.cloud.google.com) → Enable *Maps JavaScript API*

### 4. Open the app

Open `leaflet-tracker.html` in a browser, enter your credentials, and click **Launch App**.

### 5. Share with your team

Click **🔗 Share** in the top bar — copy the link and send it to your team. Anyone who opens it goes straight to the live map.

## Hosting (optional)

To give your team a permanent URL, host `leaflet-tracker.html` on any static host:

- **Netlify** — drag and drop the file at [netlify.com](https://netlify.com) (free)
- **GitHub Pages** — enable Pages on this repo, serves automatically
- **Vercel** — import this repo at [vercel.com](https://vercel.com) (free)

## Files

| File | Description |
|---|---|
| `leaflet-tracker.html` | The entire app — single self-contained file |
| `supabase-setup.sql` | Database schema and setup script |

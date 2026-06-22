# Needawebsite Marketplace

A bid-based marketplace connecting businesses with freelance web developers.

## Features

- **Standalone Frontend:** The entire application is contained within a single `index.html` file.
- **No Login Required:** Users can post and browse immediately. Phone numbers are compulsory for contact.
- **Role-based Flows:**
  - **Freelancers:** Upload portfolios with images, set categories, and define base prices.
  - **Business Owners:** Browse freelancers, filter by category and price, and reveal contact details.
- **Theming:** Supports White, Black, and Yellow themes with a toggle in the navigation.
- **Supabase Integration:** Uses Supabase for real-time data storage and image hosting.

## Setup

1. **Supabase Project:**
   - Create a project on [Supabase](https://supabase.com).
   - Run the contents of `schema.sql` in the SQL Editor.
   - Create a public storage bucket named `portfolios`.
   - Update the `supabaseUrl` and `supabaseKey` in `index.html` with your project credentials.

2. **Run Locally:**
   - Simply open `index.html` in any modern web browser.
   - Or serve it using a local server:
     ```bash
     python3 -m http.server 3000
     ```

## Backend Schema

The backend is fully managed by Supabase. The schema includes:
- `public.portfolios`: Stores freelancer project details and contact info.
- `public.job_requests`: Stores business job postings.
- `portfolios` (Storage Bucket): Stores uploaded project screenshots.

## GitHub Repository

This repository contains the standalone frontend (`index.html`) and the backend definition (`schema.sql`).

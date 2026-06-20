# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

**Threads of Kairos** is a Greek mythology-themed decision-making web app. Users create a "petition" (a titled list of "wishes"/options) and use one of two modes to pick a result:

- **Fate Mode** — randomly pulls one wish; tracks pick counts across runs
- **Remnant Mode** — eliminates wishes one-by-one until one "true destiny" remains

Guests get a persistent session via `guest_token`; registered users get saved petitions and history (Chronicles page).

## Tech Stack

- **Backend/DB**: [Supabase](https://supabase.com) (PostgreSQL + Auth + Storage)
- **Supabase CLI**: installed as a local devDependency (`npx supabase ...`)
- **Linked project ref**: `mljjleehiziqpovuojlq` (project: `thread_of_kairos`)

## Supabase CLI Commands

```bash
# Link to remote project (run once)
npx supabase link --project-ref mljjleehiziqpovuojlq

# Pull remote DB schema to local migrations
npx supabase db pull

# Push local migrations to remote
npx supabase db push

# Generate TypeScript types from remote schema
npx supabase gen types typescript --linked > types/database.types.ts

# Start local Supabase stack
npx supabase start

# Stop local Supabase stack
npx supabase stop
```

## Database Schema

Five core tables (see `reference/testing_schema.sql` for full DDL):

| Table | Purpose |
|---|---|
| `user` | Registered accounts (email + hashed password) |
| `petition` | A named decision session; owned by `user_id` OR `guest_token` |
| `wishes` | Individual options belonging to a petition |
| `petition_run` | A single execution of Fate or Remnant mode (`mode`: `'fate'` \| `'remnant'`) |
| `wish_event` | Per-wish events within a run (`event_type`: `'pulled'` \| `'eliminated'`) |

Key relationships:
- `petition` → `user` (nullable; null = guest)
- `wishes` → `petition`
- `petition_run` → `petition`, and has `result_wish_id` → `wishes` (the final chosen wish)
- `wish_event` → `petition_run` + `wishes`

Guest sessions are tracked via `petition.guest_token`; the most recent guest session should be recoverable on revisit.

## Reference Files

- `reference/user_journey.md` — full product spec including UX flows for both modes, auth popups, and the Chronicles page
- `reference/testing_schema.sql` — canonical DB schema DDL
- `reference/db_img.webp` — ERD diagram

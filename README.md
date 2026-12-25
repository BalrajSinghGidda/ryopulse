# RyoPulse 💓

**Live dashboard: https://balrajsinghgidda.github.io/ryopulse/**

RyoPulse is the HQ dashboard for **Hogwarts** — Balraj's personal staff of Muse
assistants. It tracks each member's weekly Muse usage and project progress in a
Tendril-style interface: staff roster landing, per-member dashboards, stat cards,
contribution heatmaps, and recent activity.

## Staff

- **Dumbledore** — coordinator · front door. Single-writer of the pulse core;
  readings are chat-driven (recorded while chatting, only on percent change),
  with silent safety checks at 2pm, 8pm and midnight IST. Weekly reset
  Saturdays 9:18pm IST.
- **Hermoine** — knowledge · reading · study. Relays her readings to Dumbledore
  on the same stick (30-minute throttle, change-only, flag at 70%+/reserve);
  Dumbledore records them here.

## How it works

- `index.html` — the whole dashboard (static, installable PWA). Fetches
  `pulse.json` fresh on load; no build step, no server.
- `pulse.json` — the live data feed, pushed by the recorder whenever a reading
  changes. This repo *is* the backend.
- Themes: Pink / Teal / Violet / Amber, accent mix-and-match, dark / light /
  system, Tendril / Lithic styles — unified, or themed per member via the
  Settings toggle. Preferences persist on-device.

## Honesty rules

- Days without readings are **unknown** (hatched in the heatmap), never
  interpolated.
- Usage points are derived from consecutive readings; the reset-day column is
  highlighted per member and points count across the reset.
- Flag threshold: 70% of the weekly allowance, or any reserve use.

Built with Muse. Usage percents and project list are public by design.

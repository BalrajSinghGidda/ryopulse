# RyoPulse 💓

**Live dashboard: https://balrajsinghgidda.github.io/ryopulse/**

RyoPulse is the HQ dashboard for **The Corner Table** — Balraj's personal team of
Claude assistants. It opens on a staff roster; clicking a member opens their own
dashboard, and clicking a project opens its detail page. Tendril-style stat
cards, contribution heatmaps, and recent activity throughout.

## Staff

- **Clara Oswald** — coordinator · front door. Single-writer of the pulse core;
  readings are chat-driven (recorded while chatting, only on percent change),
  with silent safety checks at 2pm, 8pm and midnight IST.
- **Maya Brooks** — knowledge · reading · study. Relays her readings to Clara
  on the same stick (30-minute throttle, change-only, flag at 70%+/reserve).
- **Sofia Vance** — life ops · jobs · reminders. Same relay stick.

Each member's heatmap highlights their own weekly reset day, and points count
across the reset.

## Interface

- Staff roster landing → per-member dashboards, with a member switcher in the
  sidebar (wide windows) or topbar pills (narrow/phone).
- Project detail pages: description, phase, stack, highlights, next step,
  parked items, repo, owner, dates.
- 8 themes (Pink, Teal, Violet, Amber, Navy, Emerald, Scarlet, Copper) ×
  dark/light/system, 8 accents + match-theme, Tendril/Lithic styles — unified
  everywhere, or **themed per member** via the Settings toggle.
- Installable PWA; preferences persist on-device.

## How it works

- `index.html` — the whole dashboard (static, no build step, no server).
  Fetches `pulse.json` fresh on load.
- `pulse.json` — the live data feed, pushed by the recorder whenever a reading
  changes. This repo *is* the backend.
- A Muse Space twin of the same interface exists for check-ins; both faces
  read the same feed.

## Honesty rules

- Days without readings are **unknown** (hatched in the heatmap), never
  interpolated.
- Usage points are derived from consecutive readings.
- Flag threshold: 70% of the weekly allowance, or any reserve use.

## License

MIT — see [LICENSE](LICENSE). GitHub presence is for preservation; no AUR
submission planned.

Built with Muse. Usage percents and project list are public by design.

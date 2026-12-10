![The Proactive Assistant Guide for OpenBot](banner.jpg)

# The Proactive Assistant Guide for OpenBot

**Turn your OpenBot agents from helpers that wait to be asked into a team that works like a chief of staff.**

This is one file, [proactive-assistant-guide.md](proactive-assistant-guide.md), that you hand to your lead bot (the one you talk to every day). It then sets itself up from the instructions inside.

## Who it's for

- **OpenBot users** who want their bots to spot deadlines, conflicts and loose ends before they do.
- **People running several bots** who want one point of contact instead of a pile of alerts.
- **Anyone busy** who is tired of asking "what's the status?"

You don't need to be a programmer. Your bot does the setup and tells you what it could not do.

## What your bot learns to do

| Area | What changes |
|---|---|
| Alerts | Speaks up only when you can still act, and avoids repeating itself |
| Routines | Watches email, calendar, travel, bills and other things you choose |
| Memory | Keeps shared tables of what you were told and who promised what |
| Teamwork | Other bots report to the lead bot, which talks to you |
| Self-checks | Looks for broken routines and counts what it missed |
| Safety | Asks before sending, paying, booking or publishing |

## How to use it

1. Download [proactive-assistant-guide.md](proactive-assistant-guide.md).
2. Attach it to a chat with your lead bot.
3. Say: "Read this guide and set it up. Tell me what you could not set up."
4. Connect any accounts it asks for, such as email or calendar.
5. After a week, ask it for the scorecard and fix what it missed.

## What gets created on your server

- A few short rules in your lead bot's instructions (`AGENTS.md`).
- A shared `PLAYBOOK.md` that your bots read before routine runs. OpenBot does not include this file; the guide creates it.
- Two short files for your standing requests and past decisions.
- Shared database tables and scheduled routines.

## Good to know

- This is a community guide, not official OpenBot documentation.
- It comes from one working setup and has not been tested on a fresh install. Adapt it to yours.
- The safety rules are instructions your bot follows, not hard technical blocks.
- More routines mean more model usage, so start with a few.

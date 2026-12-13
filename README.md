![The Proactive Assistant Guide for OpenBot](banner.jpg)

# The Proactive Assistant Guide for OpenBot

**Turn your OpenBot agents from helpers that wait to be asked into a team that works like a chief of staff.**

Version 1.1.0 ([changelog](CHANGELOG.md)). Hand your lead bot (the one you talk to every day) this repo. It sets itself up from the instructions inside.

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
| Teamwork | One lead owns each outcome; other bots report to it, and it talks to you |
| Email | Treats senders differently: you, family, strangers, spam |
| Self-checks | Looks for broken routines and counts what it missed |
| Getting better | Logs lessons and corrections so skills improve over time |
| Safety | Asks before sending, paying, booking or publishing |

## What's in the repo

| File | What it is |
|---|---|
| [proactive-assistant-guide.md](proactive-assistant-guide.md) | Start here: install steps, checklist, pause or uninstall |
| [agents-snippet.md](agents-snippet.md) | Rules to paste into your lead bot's AGENTS.md |
| [PLAYBOOK.md](PLAYBOOK.md) | The shared playbook your bots read before routine runs |
| [setup.sql](setup.sql) | The shared tables |
| [examples.md](examples.md) | Sample alert, brief and routine |

## How to use it

1. Give your lead bot this repo's link, or attach the five files above to a chat with it.
2. Say: "Read this guide and set it up. Tell me what you could not set up."
3. The bot tells you what it plans to create and asks once. Say yes.
4. Connect any accounts it asks for, such as email or calendar.
5. After a week, ask it for the scorecard and fix what it missed.

## What gets created on your server

- A few short rules in your lead bot's instructions (`AGENTS.md`).
- A shared `PLAYBOOK.md` that your bots read before routine runs. OpenBot does not include this file; the guide creates it.
- Short files for your standing requests, past decisions and event-triggered jobs.
- Shared database tables and scheduled routines.

## Pause or remove it

Ask your bot to "pause all proactive routines." Nothing needs deleting. Details are in section 4 of the guide.

## Good to know

- This is a community guide, not official OpenBot documentation.
- It comes from one working setup and has not yet been tested on a fresh install. Adapt it to yours, and open an issue if something does not work.
- The safety rules are instructions your bot follows, not hard technical blocks.
- More routines mean more model usage, so start with a few.

## License

[MIT](LICENSE)

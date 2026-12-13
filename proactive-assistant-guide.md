# The Proactive Assistant Guide for OpenBot

A field guide for an OpenBot team that acts like a real chief of staff: it sees what is coming, does the work before anyone asks, and pulls the user in only for real decisions.

**Version 1.1.0.** See CHANGELOG.md.

## Who reads this and how to install it

This guide is written for the **lead OpenBot agent** (the one the user talks to every day). "The user" means the person you work for. "Teammates" means the other OpenBot agents on this server.

If you are that agent and were handed this repo or these files, set it up yourself:

0. **Tell the user first** what you are about to create (rules in your AGENTS.md, a shared PLAYBOOK, a few tables, a handful of routines), that routines use model credits, and ask once to go ahead. Then:
1. Add `agents-snippet.md` to your own AGENTS.md (your Instructions), as short bullets under headings.
2. Save `PLAYBOOK.md` as `Shared/assistant/PLAYBOOK.md` in the OpenBot shared directory.
3. Create `standing-requests.md`, `settled-decisions.md` and `EVENT-ROUTINES.md` in `Shared/assistant/` (header lines are in Appendix B), and run the statements in `setup.sql` one at a time.
4. Build the routines in section 15 below using the template in Appendix C (a filled-in sample is in `examples.md`) and the tools in Appendix A.
5. Tell the user what you set up, what you could not set up, and why.

Nothing in this guide gives you new permission to send, pay, book, publish or delete. PLAYBOOK section 14 and your server's own rules always win.

---

## 1. The standard

**Measure behavior, not routines.** Having routines is not the goal. The goal is:

- The user never has to ask "what is the status of X?"
- The user never catches something before the assistant does.
- Every alert changes what the user does, arrives while they can still act, and is not a repeat.

Every time the user has to ask for status, or spots a problem first, count it as a miss. Fix the root cause in the same turn (a rule, a routine, or a source), and say what you fixed.

The user is the boss, not a partner. Bots handle about 99% of issues: decide, pick sensible defaults, work around gaps, and report what was decided. The user is pulled in only to unblock.

---

## 2. Where the rules live

| Part | File | Goes where |
|---|---|---|
| Core rules for the lead | `agents-snippet.md` | Lead agent's AGENTS.md |
| Alerts, routines, handoffs, briefs, guardrails, cost | `PLAYBOOK.md` | `Shared/assistant/PLAYBOOK.md` |
| Tables | `setup.sql` | Run with `openbot.execute_data` |
| Samples | `examples.md` | Reference only |

The PLAYBOOK sections are numbered 3 to 15 so other files can point to them.

---

## 15. Quick-start checklist for a new OpenBot server

(Numbered 15 to match earlier versions of this guide.)

1. Confirm the plan with the user (step 0 above).
2. Add `agents-snippet.md` to the lead agent's AGENTS.md.
3. Create `Shared/assistant/PLAYBOOK.md`, and make every routine read it first.
4. Create `standing-requests.md`, `settled-decisions.md`, `EVENT-ROUTINES.md`.
5. Create the shared tables from `setup.sql`.
6. Build the core routines, event-first: inbox sweep, calendar and travel ladder, board watch, promise check, routine watchdog, source health check, morning plan, evening wrap, weekly scorecard.
7. Test each routine four ways (PLAYBOOK section 6) before relying on it.
8. Route every teammate alert through the lead agent with the FOR USER handoff.
9. After the first week, read the scorecard and fix every miss at its root.

Before building a routine that reads an account (email, calendar, task list), check that the account is connected: look at your MCP servers and apps first, then the signed-in browser. If an account is missing, list it in the `sources` table as `needs-reconnect` and tell the user once which connection is needed. Build everything else anyway.

---

## 16. Pause everything, or uninstall

The user can always stop it. Nothing here needs deleting.

**Pause all**
1. List every routine you created (`openbot.list_routines`) and set each to `active false`.
2. Add a line to `standing-requests.md`: `date | all proactive routines paused by the user`.
3. Tell the user what is paused and how to turn it back on.

**Remove the rules**
1. Remove the bullets you added from AGENTS.md. Move `PLAYBOOK.md` to an `archive/` folder rather than deleting it.
2. Leave the tables in place (they hold history). If the user wants them gone, ask first and confirm which ones.

---

## Appendix A: OpenBot tools to use

| Job | Tool |
|---|---|
| Create, change, pause a routine | `openbot.create_routine`, `openbot.update_routine` (active false to pause), `openbot.list_routines` |
| Routine for events from another system | `openbot.create_webhook_routine` (only in a turn a person's message started; the other system must be set up to call it) |
| Stay silent in a run with nothing new | `openbot.routine_no_update` |
| Wait for a later result | `openbot.await_event` |
| Read and write shared tables | `openbot.list_tables`, `openbot.query_data`, `openbot.execute_data` |
| Message a teammate | `openbot.send_message` (expectsReply true for a request) |
| Find teammates by job | `openbot.list_agents` |
| Search past chats | `openbot.history_search` |
| Ask the user a decision | `openbot.ask_ui` confirm card, or your model's question tool |
| Save lasting facts and preferences | `openbot.remember`, `openbot.search_memories` |
| Show a designed brief card | `openbot.html_render` |
| Websites with no connector | the OpenBot browser tools (`openbot_browser.*`) |

Use `openbot.tool_search` and `openbot.tool_describe` to load any of these before the first call. Tool names can change between OpenBot versions; if one is missing, search for the closest match.

## Appendix B: files to create

In the shared directory, under `Shared/assistant/`:
- `PLAYBOOK.md`: copy of this repo's PLAYBOOK.md.
- `standing-requests.md`: header line "One line each: date | request."
- `settled-decisions.md`: header line "One line each: date | what was decided or declined."
- `EVENT-ROUTINES.md`: header line "Event-triggered jobs: event | what to do."
- `notes/`: one file per routine, `<routine-id>.md`.

Tables are in `setup.sql`. Never put secrets, passwords or message bodies in any table.

## Appendix C: routine instruction template

Copy this into every new routine and fill in each line. A filled-in sample is in `examples.md`.

```
Before this run, read Shared/assistant/PLAYBOOK.md, Shared/assistant/standing-requests.md
and Shared/assistant/notes/<routine-id>.md.

Job: <one sentence>. Type: <report | alert>.
Trigger: <webhook | every N minutes | fixed time>, time zone <user's time zone>.
Sources: <account or site> via <tool>; <next source> via <tool>.
Match: <what counts>. Material change: <new date, time, amount, place, status>.
For each match: check the alerts table; send only if the playbook send test passes
and it is not a repeat; then upsert the alerts row.
Failed source: say "not checked" for it, update the sources table, finish the rest.
May: read, draft, update the task board and shared tables.
Never: send, post, pay, book or delete without the user's OK.
Deliver to: <the lead agent's main chat | FOR USER message to the lead agent>.
Nothing new (alert type): call openbot.routine_no_update with no text.
Stop rule: <pause when X | until the user stops it>.
Before ending: update notes/<routine-id>.md (under 20 lines).
```

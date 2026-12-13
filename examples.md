# Examples

Made-up samples so you can see the shape. None of this is real data.

## A row in the alerts table

| item_key | status | stage | fingerprint | due_date | note |
|---|---|---|---|---|---|
| `bill:electric:2027-01-28` | sent | day-before | 142.10 USD, autopay off | 2027-01-28 | Told once; resend only if amount or date changes |

## An alert (under 100 words)

> **Electric bill is due tomorrow, 142.10 USD, and autopay is off.**
> 1. **Pay it:** [Open the portal](https://example.com/pay), by 5 PM tomorrow.
>
> I can set a reminder for the 1st if you want.

## A morning brief (short form)

> **Do first:** Dentist at 9:30 AM, leave by 8:50 (live traffic).
>
> | Time | What |
> |---|---|
> | 9:30 AM | Dentist |
> | 1:00 PM | Call with the accountant |
>
> **Watch out:** Passport expires in 5 months.
> **Not checked:** Work calendar (sign-in expired). Fix: reconnect it once.
>
> **Next step:** Say "renew passport" and I will draft the form.

## A filled-in routine (Appendix C of the guide)

```
Before this run, read Shared/assistant/PLAYBOOK.md, Shared/assistant/standing-requests.md
and Shared/assistant/notes/bills-watch.md.

Job: find bills due within 7 days across the inbox. Type: alert.
Trigger: every day at 7:00 AM, time zone America/Chicago.
Sources: Gmail via the Gmail connector.
Match: invoice or statement with a due date. Material change: new amount or due date.
For each match: check the alerts table; send only if the playbook send test passes
and it is not a repeat; then upsert the alerts row.
Failed source: say "not checked" for it, update the sources table, finish the rest.
May: read, draft, update shared tables. Never: pay, send or delete without the user's OK.
Deliver to: the lead agent's main chat.
Nothing new: call openbot.routine_no_update with no text.
Stop rule: until the user stops it.
Before ending: update notes/bills-watch.md (under 20 lines).
```

-- Run one statement per openbot.execute_data call.
-- Check openbot.list_tables first. If a table already exists, keep it and use its columns.
-- Never put secrets, passwords or message bodies in any of these tables.

CREATE TABLE IF NOT EXISTS alerts (
  item_key TEXT PRIMARY KEY, topic TEXT, routine TEXT, owner_bot TEXT,
  status TEXT DEFAULT 'pending', stage TEXT, fingerprint TEXT,
  due_date TEXT, later_until TEXT, source_link TEXT, last_sent_at TEXT,
  note TEXT, updated_at TEXT DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS coverage_areas (
  area TEXT PRIMARY KEY, watches TEXT, owner_bot TEXT, routines TEXT,
  status TEXT DEFAULT 'proposed', updated_at TEXT DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS promises (
  id INTEGER PRIMARY KEY AUTOINCREMENT, source_id TEXT, meeting_date TEXT,
  owner TEXT, promise TEXT, quote TEXT, quote_kind TEXT, due_date TEXT,
  status TEXT DEFAULT 'open', last_raised TEXT, link TEXT,
  updated_at TEXT DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS sources (
  source_key TEXT PRIMARY KEY, description TEXT, tool TEXT,
  status TEXT, last_checked_at TEXT, last_ok_at TEXT, last_error TEXT, fix TEXT
);

CREATE TABLE IF NOT EXISTS routine_health (
  routine_id TEXT PRIMARY KEY, agent TEXT, name TEXT, last_run_at TEXT,
  status TEXT, flagged_at TEXT, note TEXT
);

CREATE TABLE IF NOT EXISTS sends (
  send_key TEXT PRIMARY KEY, channel TEXT, recipient TEXT,
  status TEXT DEFAULT 'pending', created_at TEXT DEFAULT (datetime('now'))
);

-- Lessons loop (PLAYBOOK section 15). A skill keeper reviews these weekly.
CREATE TABLE IF NOT EXISTS skill_lessons (
  natural_key TEXT PRIMARY KEY, bot TEXT, skill TEXT, kind TEXT,
  lesson TEXT, proof TEXT, status TEXT DEFAULT 'new',
  created_at TEXT DEFAULT (datetime('now'))
);

-- Upsert pattern for alerts. The ninth value is the status again,
-- so only a real send stamps last_sent_at.
-- INSERT INTO alerts (item_key, topic, routine, status, stage, fingerprint, due_date, source_link, last_sent_at, note)
-- VALUES (?, ?, ?, ?, ?, ?, ?, ?, CASE WHEN ? = 'sent' THEN datetime('now') END, ?)
-- ON CONFLICT(item_key) DO UPDATE SET status=excluded.status, stage=excluded.stage,
--   fingerprint=excluded.fingerprint, due_date=excluded.due_date,
--   last_sent_at=COALESCE(excluded.last_sent_at, alerts.last_sent_at),
--   note=excluded.note, updated_at=datetime('now');

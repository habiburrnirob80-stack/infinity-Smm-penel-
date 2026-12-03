
PRAGMA foreign_keys = ON;

---
CREATE TABLE IF NOT EXISTS users (
  id                INTEGER PRIMARY KEY AUTOINCREMENT,
  telegram_id       TEXT NOT NULL UNIQUE,
  username          TEXT,
  first_name        TEXT,
  photo_url         TEXT,
  api_token         TEXT UNIQUE,
  balance           REAL NOT NULL DEFAULT 0,
  banned            INTEGER NOT NULL DEFAULT 0,
  onboarded         INTEGER NOT NULL DEFAULT 0,
  referred_by       TEXT,                        
  referral_earnings REAL NOT NULL DEFAULT 0,     
  lifetime referral bonus earned
  created_at        TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_users_referred_by ON users(referred_by);


CREATE TABLE IF NOT EXISTS platforms (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  name        TEXT NOT NULL,
  icon        TEXT,                             
  sort_order  INTEGER NOT NULL DEFAULT 0,
  status      TEXT NOT NULL DEFAULT 'active'     
);

CREATE TABLE IF NOT EXISTS categories (
  id           INTEGER PRIMARY KEY AUTOINCREMENT,
  platform_id  INTEGER NOT NULL REFERENCES platforms(id),
  name         TEXT NOT NULL,
  icon         TEXT,
  tag          TEXT,                          
  sort_order   INTEGER NOT NULL DEFAULT 0,
  status       TEXT NOT NULL DEFAULT 'active'
);
CREATE INDEX IF NOT EXISTS idx_categories_platform ON categories(platform_id);

CREATE TABLE IF NOT EXISTS services (
  id              INTEGER PRIMARY KEY AUTOINCREMENT,
  public_id       INTEGER NOT NULL UNIQUE,       
  category_id     INTEGER NOT NULL REFERENCES categories(id),
  name            TEXT NOT NULL,
  cost_rate       REAL,
  markup_percent  REAL,
  rate            REAL NOT NULL,
  min_qty         INTEGER NOT NULL DEFAULT 100,
  max_qty         INTEGER NOT NULL DEFAULT 10000,
  description     TEXT,
  avg_time        TEXT,
  link_type       TEXT,
  start_type      TEXT,
  speed_info      TEXT,
  refill_days     INTEGER NOT NULL DEFAULT 0,     
  provider_id     TEXT,                           
  status          TEXT NOT NULL DEFAULT 'active',
  sort_order      INTEGER NOT NULL DEFAULT 0
);
CREATE INDEX IF NOT EXISTS idx_services_category ON services(category_id);


CREATE TABLE IF NOT EXISTS orders (
  id                INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id           INTEGER NOT NULL REFERENCES users(id),
  service_id        INTEGER REFERENCES services(id),
  service_public_id INTEGER,
  service_name      TEXT,
  category_name     TEXT,
  platform_name     TEXT,
  link              TEXT,
  quantity          INTEGER NOT NULL,
  charge            REAL NOT NULL,
  status            TEXT NOT NULL DEFAULT 'Pending', 
  source            TEXT,                          
  refill_available  INTEGER NOT NULL DEFAULT 0,
  provider_order_id TEXT,
  provider_error    TEXT,
  start_count       INTEGER,
  remains           INTEGER,
  refill_id         TEXT,
  refill_status     TEXT,
  created_at        TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_orders_user ON orders(user_id);
CREATE INDEX IF NOT EXISTS idx_orders_status ON orders(status);
CREATE INDEX IF NOT EXISTS idx_orders_provider_order_id ON orders(provider_order_id);

CREATE TABLE IF NOT EXISTS transactions (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id     INTEGER NOT NULL REFERENCES users(id),
  type        TEXT NOT NULL,    
  amount      REAL NOT NULL,     
  created_at  TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_transactions_user ON transactions(user_id);


CREATE TABLE IF NOT EXISTS deposit_requests (
  id                  INTEGER PRIMARY KEY AUTOINCREMENT,
  user_id             INTEGER NOT NULL REFERENCES users(id),
  amount              REAL NOT NULL,
  reference_code      TEXT NOT NULL UNIQUE,
  provider_invoice_id TEXT,              
  pay_url             TEXT,               
  status              TEXT NOT NULL DEFAULT 'Pending', 
  admin_note          TEXT,
  created_at          TEXT NOT NULL DEFAULT (datetime('now')),
  updated_at          TEXT NOT NULL DEFAULT (datetime('now'))
);
CREATE INDEX IF NOT EXISTS idx_deposit_requests_user ON deposit_requests(user_id);
CREATE INDEX IF NOT EXISTS idx_deposit_requests_status ON deposit_requests(status);
CREATE INDEX IF NOT EXISTS idx_deposit_requests_reference ON deposit_requests(reference_code);


CREATE TABLE IF NOT EXISTS force_join_channels (
  id          INTEGER PRIMARY KEY AUTOINCREMENT,
  name        TEXT NOT NULL,           
  chat_id     TEXT,                         
  join_link   TEXT NOT NULL,
  sort_order  INTEGER NOT NULL DEFAULT 0,
  status      TEXT NOT NULL DEFAULT 'active',
  created_at  TEXT NOT NULL DEFAULT (datetime('now'))
);

CREATE TABLE IF NOT EXISTS settings (
  key    TEXT PRIMARY KEY,
  value  TEXT
);

INSERT INTO settings (key, value) VALUES ('site_name', 'Amar SMM') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('currency', 'BDT') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('currency_symbol', '৳') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('deposit_quick_amounts', '500,1000,2000,5000,10000') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('default_markup_percent', '50') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('referral_bonus_percent', '5') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('force_join_enabled', '0') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('deposit_expiry_minutes', '30') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('provider_auto_order', '0') ON CONFLICT(key) DO NOTHING;
INSERT INTO settings (key, value) VALUES ('admin_password', 'changeme123') ON CONFLICT(key) DO NOTHING;

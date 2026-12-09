CREATE TABLE audit_logs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  actor_type TEXT NOT NULL,
  admin_id INTEGER,
  actor_name TEXT NOT NULL DEFAULT '',
  actor_role TEXT NOT NULL DEFAULT '',
  action TEXT NOT NULL,
  resource TEXT NOT NULL,
  resource_id TEXT NOT NULL DEFAULT '',
  summary TEXT NOT NULL DEFAULT '',
  detail TEXT NOT NULL DEFAULT '',
  ip_hash TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL
);

CREATE INDEX idx_audit_created ON audit_logs (created_at DESC);
CREATE INDEX idx_audit_resource ON audit_logs (resource, created_at DESC);
CREATE INDEX idx_audit_admin ON audit_logs (admin_id, created_at DESC);

INSERT INTO admin_menus (parent_id, label, kind, target, sort_order, admin_only, enabled, created_at, updated_at)
SELECT parent_id, '操作記錄', 'item', 'audit', 15, 1, 1, 1732000000000, 1732000000000
FROM admin_menus
WHERE target = 'users'
  AND NOT EXISTS (SELECT 1 FROM admin_menus WHERE target = 'audit')
LIMIT 1;

INSERT INTO admin_menus (parent_id, label, kind, target, sort_order, admin_only, enabled, created_at, updated_at)
SELECT id, '操作記錄', 'item', 'audit', 15, 1, 1, 1732000000000, 1732000000000
FROM admin_menus
WHERE kind = 'group' AND label = '系統設定'
  AND NOT EXISTS (SELECT 1 FROM admin_menus WHERE target = 'audit')
LIMIT 1;

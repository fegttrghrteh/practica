DO $$
BEGIN
   IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 's2_reader') THEN
      CREATE ROLE s2_reader NOLOGIN;
   END IF;
   IF NOT EXISTS (SELECT FROM pg_roles WHERE rolname = 's2_editor') THEN
      CREATE ROLE s2_editor NOLOGIN;
   END IF;
END
$$;

GRANT USAGE ON SCHEMA s2_sp TO s2_reader, s2_editor;

GRANT SELECT ON TABLE s2_sp.work_orders TO s2_reader;
GRANT SELECT, INSERT, UPDATE ON TABLE s2_sp.work_orders TO s2_editor;
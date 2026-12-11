CREATE ROLE s2_reader NOLOGIN;
CREATE ROLE s2_editor NOLOGIN;
ALTER ROLE s2_editor NOSUPERUSER NOCREATEDB NOCREATEROLE NOLOGIN;
SELECT rolname, rolcanlogin, rolsuper, rolcreatedb, rolcreaterole
FROM pg_roles WHERE rolname IN ('s2_reader','s2_editor');

GRANT USAGE ON SCHEMA s2_sp TO s2_reader, s2_editor;

GRANT SELECT ON TABLE s2_sp.work_orders TO s2_reader;
GRANT SELECT, INSERT, UPDATE ON TABLE s2_sp.work_orders TO s2_editor;
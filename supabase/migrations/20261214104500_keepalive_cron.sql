-- Keepalive cron job di dalam Postgres Supabase (pg_cron).
-- Tujuan: mengakses database setiap 2 hari sekali agar project Supabase free tier tidak ter-pause karena tidak ada aktivitas selama 7 hari.
--
-- CARA PAKAI: salin seluruh isi file ini ke Dashboard Supabase > SQL Editor,
-- lalu jalankan (Run). Aman dijalankan ulang (idempotent).

-- 1. Aktifkan ekstensi pg_cron jika belum aktif.
CREATE EXTENSION IF NOT EXISTS pg_cron;

-- 2. Hapus jadwal lama dengan nama yang sama jika sudah ada agar tidak duplikat.
SELECT cron.unschedule('gemurung2-keepalive')
 WHERE EXISTS (SELECT 1 FROM cron.job WHERE jobname = 'gemurung2-keepalive');

-- 3. Jadwalkan query ringan setiap 2 hari sekali pada pukul 00:00 UTC.
SELECT cron.schedule('gemurung2-keepalive', '0 0 */2 * *', 'select 1;');

-- 4. Verifikasi (opsional):
-- SELECT jobid, jobname, schedule, command, active FROM cron.job;
-- SELECT * FROM cron.job_run_details ORDER BY start_time DESC LIMIT 10;

-- =============================================
-- إعداد قاعدة البيانات في Supabase
-- نفّذ هذا الملف في Supabase SQL Editor
-- =============================================

-- 1. جدول المساكن
CREATE TABLE IF NOT EXISTS public.housing (
  id                  BIGSERIAL PRIMARY KEY,
  jiha_mutasarefa     TEXT,
  ism_wilaya          TEXT,
  ism_muatamadiya     TEXT,
  adad_rutbi          TEXT,
  mutasaref           TEXT,
  unwaan              TEXT,
  masaha_mughattat    NUMERIC,
  kahraba             TEXT,
  adad_kahraba        TEXT,
  adad_hammam         INTEGER,
  adad_dush           INTEGER,
  adad_matbakh        INTEGER,
  adad_ghuraf         INTEGER,
  adad_maa            TEXT,
  masaha_jumliya      NUMERIC,
  naw_mahal           TEXT,
  tarikh_binaa        TEXT,
  adad_rasm           TEXT,
  wadia_iqariya       TEXT,
  ism_shagil          TEXT,
  laqab_shagil        TEXT,
  tarikh_wilada       TEXT,
  rutba               TEXT,
  khitta              TEXT,
  tarikh_ishghal      TEXT,
  created_at          TIMESTAMPTZ DEFAULT NOW(),
  updated_at          TIMESTAMPTZ DEFAULT NOW()
);

-- 2. تفعيل Row Level Security
ALTER TABLE public.housing ENABLE ROW LEVEL SECURITY;

-- 3. سماح للمستخدمين المسجلين فقط بالقراءة والكتابة
CREATE POLICY "authenticated_read" ON public.housing
  FOR SELECT TO authenticated USING (true);

CREATE POLICY "authenticated_insert" ON public.housing
  FOR INSERT TO authenticated WITH CHECK (true);

CREATE POLICY "authenticated_delete" ON public.housing
  FOR DELETE TO authenticated USING (true);

-- 4. جدول سجل رفع الملفات
CREATE TABLE IF NOT EXISTS public.upload_log (
  id          BIGSERIAL PRIMARY KEY,
  filename    TEXT,
  rows_count  INTEGER,
  uploaded_by TEXT,
  uploaded_at TIMESTAMPTZ DEFAULT NOW()
);

ALTER TABLE public.upload_log ENABLE ROW LEVEL SECURITY;

CREATE POLICY "authenticated_log_read" ON public.upload_log
  FOR SELECT TO authenticated USING (true);

CREATE POLICY "authenticated_log_insert" ON public.upload_log
  FOR INSERT TO authenticated WITH CHECK (true);

-- 5. Index لتسريع البحث
CREATE INDEX IF NOT EXISTS idx_housing_wilaya    ON public.housing(ism_wilaya);
CREATE INDEX IF NOT EXISTS idx_housing_mutasaref ON public.housing(mutasaref);
CREATE INDEX IF NOT EXISTS idx_housing_naw       ON public.housing(naw_mahal);

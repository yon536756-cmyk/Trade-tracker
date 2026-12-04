// הגדרות החיבור ל־Supabase.
// מעתיקים את שני הערכים מ־Supabase: Project Settings ← API (או Data API).
// המפתח כאן הוא המפתח הציבורי (anon / publishable). מותר שיהיה גלוי באתר:
// הנתונים מוגנים על ידי ההרשאות (RLS) שבקובץ supabase.sql.
// לעולם אל תשים כאן את מפתח ה־service_role / secret.
window.TT_CONFIG = {
  supabaseUrl: '',
  supabaseKey: ''
};

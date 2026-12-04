# TradeTracker

יומן מסחר אישי: רישום טריידים, ניהול סיכונים, עקומת הון וניתוח ביצועים.
האתר הוא קובץ HTML אחד, בלי שרת ובלי שלב בנייה.

## קבצים

| קובץ | מה הוא |
|---|---|
| `index.html` | האתר עצמו |
| `config.js` | כתובת ומפתח ציבורי של Supabase |
| `supabase.sql` | יוצר את הטבלאות וההרשאות ב־Supabase (מריצים פעם אחת) |
| `vendor/supabase.js` | ספריית Supabase (גרסה 2.119.2), כדי שהאתר לא יהיה תלוי באתר חיצוני |

## הקמה

1. **Supabase**: פותחים פרויקט חינמי ב־supabase.com.
2. ב־**SQL Editor** מריצים את התוכן של `supabase.sql`.
3. ב־**Project Settings ← API** מעתיקים את **Project URL** ואת המפתח הציבורי (**anon** / **publishable**) לתוך `config.js`.
4. ב־**Authentication ← URL Configuration** מגדירים את **Site URL** לכתובת האתר (למשל `https://<user>.github.io/Trade-tracker/`).
5. **GitHub Pages**: ב־Settings ← Pages בוחרים Deploy from a branch ← `main` ← `/ (root)`.

בלי `config.js` מלא, האתר עובד במצב מקומי ושומר את הנתונים רק בדפדפן.

## מחירי שוק

בעמוד לוח הבקרה, ליד הפוזיציות הפתוחות, מזינים מפתח API של Alpha Vantage (alphavantage.co).
המפתח נשמר בהגדרות האישיות שלך ב־Supabase, ולא בקוד.
בתוכנית החינמית מקבלים את מחיר הסגירה האחרון, ועד 25 בקשות ביום.

## גיבוי

"ייצוא CSV" בעמוד "הטריידים שלי" מוריד את כל הטריידים. "ייבוא CSV" מחזיר אותם.

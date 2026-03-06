# 🏠 مساكن مؤسسة البحث والتعليم — دليل النشر

## الخطوات (30 دقيقة فقط)

---

## الخطوة 1: إنشاء قاعدة البيانات في Supabase (10 دقائق)

1. اذهب إلى https://supabase.com وسجّل حساباً مجانياً
2. اضغط **"New Project"** وأدخل:
   - اسم المشروع: `housing-dashboard`
   - كلمة سر قاعدة البيانات: (احتفظ بها)
   - المنطقة: اختر الأقرب (Europe West)
3. انتظر إنشاء المشروع (دقيقتان)
4. اذهب إلى **SQL Editor** (من القائمة الجانبية)
5. انسخ محتوى ملف `supabase_setup.sql` والصقه في المحرر
6. اضغط **"Run"** ✅

---

## الخطوة 2: الحصول على مفاتيح Supabase

1. اذهب إلى **Settings > API**
2. انسخ:
   - **Project URL** (مثال: `https://xxxx.supabase.co`)
   - **anon public key** (مفتاح طويل يبدأ بـ `eyJ...`)

---

## الخطوة 3: إضافة المفاتيح في التطبيق

افتح ملف `public/index.html` وابحث عن هذين السطرين:

```javascript
const SUPABASE_URL = 'YOUR_SUPABASE_URL';
const SUPABASE_ANON_KEY = 'YOUR_SUPABASE_ANON_KEY';
```

ضع مفاتيحك:

```javascript
const SUPABASE_URL = 'https://xxxxxxxxxxxx.supabase.co';
const SUPABASE_ANON_KEY = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...';
```

---

## الخطوة 4: إضافة المستخدمين (أعضاء الفريق)

1. في Supabase، اذهب إلى **Authentication > Users**
2. اضغط **"Add User"** لكل عضو في الفريق:
   - البريد الإلكتروني
   - كلمة السر
3. كرر لكل عضو

---

## الخطوة 5: النشر على Vercel (5 دقائق)

### الطريقة السريعة (بدون Git):
1. اذهب إلى https://vercel.com وسجّل حساباً
2. اضغط **"Add New > Project"**
3. اضغط **"Upload"** وارفع مجلد المشروع كاملاً (housing-app)
4. اضغط **"Deploy"** ✅
5. ستحصل على رابط مثل: `https://housing-dashboard.vercel.app`

### الطريقة الاحترافية (مع GitHub):
1. أنشئ مستودعاً على https://github.com
2. ارفع الملفات
3. في Vercel اربط المستودع → يتحدث تلقائياً عند كل تعديل

---

## الخطوة 6: رفع البيانات للمرة الأولى

1. افتح رابط التطبيق
2. سجّل الدخول بأحد الحسابات التي أنشأتها
3. اضغط **"📂 رفع ملف Excel"**
4. اختر ملف Excel الخاص بالمساكن
5. انتظر رفع البيانات (دقيقة واحدة تقريباً)
6. الآن كل أعضاء الفريق يرون نفس البيانات! ✅

---

## هيكل الملفات

```
housing-app/
├── public/
│   └── index.html        ← التطبيق كاملاً
├── vercel.json           ← إعدادات Vercel
├── supabase_setup.sql    ← إعداد قاعدة البيانات
└── README.md             ← هذا الدليل
```

---

## ملاحظات مهمة

- ✅ **مجاني كلياً** — Supabase مجاني حتى 500MB و 50,000 مستخدم/شهر
- ✅ **Vercel مجاني** للمشاريع الشخصية والفرق الصغيرة
- ✅ **رفع Excel** يحدّث البيانات للجميع فوراً
- ⚠️ فقط المستخدمون المسجلون يمكنهم الدخول
- ⚠️ احتفظ بمفاتيح Supabase بسرية تامة

---

## مشاكل شائعة

| المشكلة | الحل |
|---------|------|
| "Invalid login credentials" | تأكد من إضافة المستخدم في Supabase > Authentication |
| البيانات لا تظهر | تأكد من تنفيذ `supabase_setup.sql` بالكامل |
| خطأ CORS | تأكد من صحة SUPABASE_URL وANON_KEY |

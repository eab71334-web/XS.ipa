# XS-ipa

توقيع وتثبيت تطبيقات IPA مباشرةً بدون جلبريك — باستخدام شهادة Enterprise من **Ecolab Inc**.

---

## ⚡ الإعداد السريع

### 1. إنشاء المستودع على GitHub

```bash
gh repo create XS-ipa --public --source=. --push
```

### 2. رفع الشهادات (تلقائي)

```bash
chmod +x setup.sh
./setup.sh Ecolab_Inc.p12 Ecolab_Inc.mobileprovision AppleP12.com
```

أو يدوياً من **Settings → Secrets and variables → Actions**:

| Secret | القيمة |
|--------|---------|
| `P12_BASE64` | `base64 Ecolab_Inc.p12` |
| `P12_PASSWORD` | `AppleP12.com` |
| `PROVISION_BASE64` | `base64 Ecolab_Inc.mobileprovision` |

### 3. تفعيل GitHub Pages

- اذهب لـ **Settings → Pages**
- المصدر: **GitHub Actions** أو **main branch / root**

---

## 🖊️ توقيع IPA

### من الموقع
افتح `https://YOUR_USERNAME.github.io/XS-ipa` وأدخل رابط IPA.

### من GitHub Actions مباشرة
1. اذهب لـ **Actions → Sign IPA**
2. اضغط **Run workflow**
3. أدخل رابط IPA واسم التطبيق
4. انتظر 2-3 دقائق
5. حمّل IPA الموقّع من Artifacts

---

## 📋 معلومات الشهادة

| المعلومة | القيمة |
|---------|---------|
| الشركة | Ecolab Inc |
| Team ID | 3YYH3MTSSU |
| Bundle ID | 3YYH3MTSSU.com.apps.epid |
| النوع | iPhone Distribution (Enterprise) |
| الصلاحية | حتى سبتمبر 2027 |

---

## 📲 طريقة التثبيت على iPhone

1. افتح رابط IPA الموقّع في **Safari**
2. اضغط تثبيت
3. اذهب لـ **الإعدادات → عام → VPN وإدارة الأجهزة**
4. ثق بـ **Ecolab Inc**
5. افتح التطبيق ✅

---

## ⚠️ ملاحظة

هذه الأداة للاستخدام الشخصي فقط. الشهادة Enterprise مخصصة لتوزيع داخلي.

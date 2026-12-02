# حسابداری شادینو — نسخه اندروید

اپلیکیشن اندروید بومی، ساخته‌شده از فایل `Shadino_Mobile.html` با WebView.

## مشخصات

| مورد | مقدار |
|---|---|
| Package | `com.shadino.accounting` |
| نام اپ | حسابداری شادینو |
| حداقل اندروید | ۵٫۰ (API 21) |
| نسخه هدف | اندروید ۱۴ (API 34) |
| حجم APK | خیلی کم (بدون هیچ وابستگی خارجی) |
| آیکون | از لوگوی خود شادینو (adaptive + legacy) |

## ساخت APK

**راه ۱ — اندروید استودیو (پیشنهادی):**
1. اندروید استودیو را باز کنید → `Open` → پوشه `ShadinoAndroid`
2. بعد از همگام‌سازی Gradle، از منوی `Build → Build Bundle(s)/APK(s) → Build APK(s)` خروجی بگیرید.
3. APK در `app/build/outputs/apk/debug/app-debug.apk` ساخته می‌شود.

**راه ۲ — خط فرمان:**
```bash
cd ShadinoAndroid
./gradlew assembleDebug      # خروجی: app/build/outputs/apk/debug/
./gradlew assembleRelease    # نسخه release
```

## تغییر مسیر ذخیره فایل‌ها
دکمه‌های «دانلود بکاپ» و «دانلود CSV» در اندروید پنجره ذخیره (`ACTION_CREATE_DOCUMENT`) را باز می‌کنند؛
یعنی کاربر محل ذخیره (Download، Drive و...) را خودش انتخاب می‌کند. این رفتار توسط `MainActivity.java` (کلاس `Bridge`) کنترل می‌شود.

## بکاپ خودکار
`res/xml/backup_rules.xml` فعال است؛ دیتای localStorage در بکاپ ابری اندروید شامل می‌شود.

## CI خودکار (اختیاری)
فایل `.github/workflows/android-build.yml` اضافه شده؛ اگر پروژه را روی GitHub بگذارید،
با هر push فایل APK به‌صورت artifact ساخته می‌شود.

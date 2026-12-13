# محوّل الأسماء (Camelizer Dart)

English: [README.md](README.md)

سكربت Dart صغير يصلّح الأسماء المكتوبة بطريقة غلط في مشاريع Flutter & Dart.

بعض المشاريع تكتب الثوابت والمتغيرات وقيم الـ enum بأسلوب `SCREAMING_SNAKE_CASE` (مثل `MAX_RETRY_COUNT` و `GUEST_USER`).\
السكربت يحوّلها للأسلوب اللي توصي فيه Flutter & Dart وهو `lowerCamelCase` (مثل `maxRetryCount` و `guestUser`)، ويعدّل كل مكان تُستخدم فيه.

اللي يغيّره داخل مجلد `lib`:

- أسماء `const` و `final` المكتوبة بالحروف الكبيرة (ومنها الـ `static` داخل الكلاسات)
- قيم الـ enum

يعرض لك كل التغييرات أول، وما يعدّل الملفات إلا إذا جاوبت `y`.

> [!WARNING]
> **إخلاء مسؤولية:** محوّل الأسماء مقدّم **"كما هو" وبدون أي ضمان**.\
> المطوّر والمساهمين **مو مسؤولين** عن أي ضرر، ولا عن ضياع البيانات، ولا عن أي خسارة بسبب استخدام المشروع أو عدم القدرة على استخدامه.\
> استخدامك له على مسؤوليتك.

## التشغيل

انسخ `snake_to_camel.dart` لجذر المشروع اللي تبي تصلّحه (جنب مجلد `lib`)، وبعدين شغّل:

```bash
dart run snake_to_camel.dart
```

التعديل يصير على نفس الملفات، فسوّ commit أو خذ نسخة احتياطية قبل.\
النصوص اللي داخل `"..."` و `'...'` والتعليقات ما تتغيّر، يتغيّر الكود بس، ومنه `$NAME` و `${NAME}` داخل النصوص.

### جرّبه

في المستودع ملف تجربة [lib/main.dart](lib/main.dart) فيه ثوابت وقيم enum بأسماء غلط.\
شغّل الأمر فوق في هذا المجلد وشوف السكربت وهو يشتغل.

## نسخة بايثون

فيه نسخة بايثون من السكربت: [camelizer_python](https://github.com/Makintoshz/camelizer_python).

## الرخصة

حقوق النشر (c) 2026 Makintoshz.\
مرخّص تحت [GNU Affero General Public License v3.0](LICENSE) (AGPL-3.0).\
المشروع مقدّم كما هو وبدون ضمان، شوف إخلاء المسؤولية فوق.

## ادعمني

إذا المشروع فادك، تقدر تدعمه من هنا:

- **Bitcoin (BTC):** `bc1qzygngwzmvtm8ec3lufxn38p5le37yncst0ptme`
- **Ethereum (ETH):** `0xf657Bc52bb3eFC44276f521aa947229c92A22651`
- **USDT (TRON / TRC20):** `TSnDYLQnwF9uBwj1p9N1chL8EYbwgWjRhS`
- **PayPal:** https://www.paypal.com/ncp/payment/TMERR4EV3MGXG
- **Ko-fi:** https://ko-fi.com/makintoshz

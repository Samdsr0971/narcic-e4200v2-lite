# Narcic Lite — Linksys E4200 V2

نسخه سبک Narcic Gateway برای Cisco/Linksys E4200 V2 (kirkwood/generic، رم ۱۲۸ مگ).
فقط پنل Narcic دیده می‌شود؛ منوی OpenWrt/LuCI نیست.

- موتورهای واقعی: WireGuard کرنلی، Xray، Tor، OpenVPN
- دانگل USB منبع اینترنت/WAN، وای‌فای داخلی AP، وای‌فای و LAN در یک شبکه
- فلش USB: حافظه اضافه/extroot و نصب/آپدیت از فایل روی فلش با چک checksum
- ضد هنگ: سرویس کم، لاگ محدود، watchdog سبک، zram

صادقانه: Aether و Psiphon و Firefox روی این پردازنده/رم اجرا نمی‌شوند و در پنل نیستند.
بوت و موتورها روی خود E4200 هنوز تست نشده‌اند؛ آماده تست روی سخت‌افزار است.

راهنمای کامل فارسی: [README-fa.md](README-fa.md)

## نصب
- از OpenWrt فعلی: فایل `sysupgrade`، تیک حفظ تنظیمات را بردار.
- از فریمور اصلی: فایل `factory`.
- بعد از بوت: `192.168.1.1` — اول رمز پنل، بعد وای‌فای و دانگل.

## بیلد
GitHub Actions با ImageBuilder رسمی OpenWrt 25.12.7 می‌سازد:
`.github/workflows/build.yml` یا محلی با `./build.sh`.

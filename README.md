# AVASH-Ultra-Pro

نسخه **نهایی و فوق حرفه‌ای Bash Server Control Panel** برای مدیریت، بهینه‌سازی و مانیتورینگ سرورهای سنگین و حرفه‌ای.  
این ابزار مخصوص سرورهای **VPN-heavy، API-heavy، Docker-heavy، Xray، Pasarguard و Marzban** طراحی شده است.

---

## ⚡ قابلیت‌های اصلی

- **ULTRA Limits و file-max فوق‌العاده**  
  افزایش تعداد فایل‌ها و کانکشن‌ها تا 3,000,000 و 100M  

- **Kernel & Network Optimization پیشرفته**  
  - TCP/UDP tuning، Window scaling، FIN timeout، MTU، backlog بالا  
  - tcp_fastopen، tcp_keepalive، tcp_tw_reuse، tcp_mtu_probing  

- **BBRv2 + fq_pie**  
  بهترین کنترل‌کننده تراکم TCP برای سرورهای پر ترافیک  

- **Docker Optimization حرفه‌ای**  
  - ulimit بالا برای کانتینرها  
  - auto-restart کانتینرها در صورت فشار زیاد  
  - مانیتورینگ منابع هر کانتینر (CPU/RAM/Network)  

- **Anti-DDoS و Rate-limit پیشرفته**  
  - Conn-limit پویا و SYN-flood protection  
  - IP blacklist / whitelist  
  - Burst limit دینامیک  

- **Visual Interactive Dashboard**  
  - نمودارهای ASCII + Live Stats + Historical Graph  
  - مصرف CPU، RAM، Load، Network Traffic، Active Ports، TCP Connections  

- **Monitoring & Alert System حرفه‌ای**  
  - هشدار لحظه‌ای روی ترمینال + تلگرام + فایل log  
  - Threshold پویا برای کانکشن‌ها و Load  
  - CSV Export مصرف سرور و کانکشن‌ها  

- **Log Rotation خودکار و Historical Logs**  
  - جلوگیری از پر شدن دیسک  
  - نمودارهای مصرف منابع در بازه‌های زمانی  

- **Server Auto-Healing**  
  - ریستارت خودکار سرویس‌ها و کانتینرها در صورت فشار زیاد یا crash  
  - ریستارت خودکار سرور در صورت load خیلی بالا  

- **منوی Bash تعاملی و رنگی**  
  - انتخاب بخش‌ها، اجرای مانیتورینگ، مشاهده نمودارها و Alertها  
  - اعمال همه تنظیمات بدون نیاز به ریبوت کامل  

---

## 🚀 نصب و اجرا

برای نصب و اجرای نسخه نهایی کافیست دستور زیر را روی سرور خود اجرا کنید:

```bash
bash <(curl -sL https://raw.githubusercontent.com/erfanesmizadh/AVASH-Ultra-Pro/main/install.sh)

# Progremer Android (starter gratis)

Wrapper Android sederhana (WebView) untuk Progremer. Ini **bukan** rilis Play Store; ini basis APK gratis.

## Yang perlu (gratis)
- JDK 17 (gratis)
- Android SDK + command line tools (gratis)
- Gradle (gratis)

## Build (contoh)
```bash
# dari folder progremer/android
gradle wrapper   # jika gradle terpasang
./gradlew assembleDebug
```
APK debug: `app/build/outputs/apk/debug/app-debug.apk`

## Catatan
- Ganti `HOME_URL` di `MainActivity.java` ke alamat Progremer kamu.
- Distribusi gratis: bagikan APK langsung / GitHub Releases.
- Play Store butuh akun developer berbayar (tidak disarankan oleh aturan proyek ini).

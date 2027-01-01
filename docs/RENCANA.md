# Rencana Progemer (gratis)

## Tujuan
Aplikasi/alat agen coding bernama **Progemer** dengan kontrol penuh pengguna: setiap perintah/aksi butuh izin langsung.

## Fase 0 - Fondasi (sekarang)
- [x] Nama: Progemer
- [x] Aturan default: semua aksi `ask`
- [x] Atribusi & batasan lisensi
- [ ] Tentukan bentuk produk: (A) config/preset OpenCode, (B) fork CLI, (C) app desktop/mobile

## Fase 1 - MVP aman (gratis)
- Pilih basis: fork dari https://github.com/anomalyco/opencode (MIT, gratis)
- Rebrand total ke "Progemer" (nama, ikon, paket, teks) + catatan "tidak berafiliasi dengan OpenCode"
- Pertahankan LICENSE MIT + atribusi
- Default permission: `*` -> `ask`
- Uji: perintah aman ditanya, perintah berbahaya ditanya/ditolak sesuai aturan

## Fase 2 - Distribusi gratis
- Build binary/APK lewat pipeline gratis (GitHub Actions free tier / build lokal)
- Rilis via GitHub Releases (gratis)
- (Opsional gratis) paket F-Droid / unduh APK langsung

## Yang TIDAK dipakai (karena berbayar)
- Akun developer Google Play (berbayar) -> diganti distribusi gratis
- Layanan/model berbayar/API berbayar -> pakai model/layanan gratis atau lokal

## Risiko yang harus dijaga
- Jangan salah klaim afiliasi dengan OpenCode
- Jangan hapus lisensi MIT saat fork
- Jangan aktifkan izin otomatis berbahaya secara default

# Rencana Eksekusi Progremer (lanjutan)

## Status sekarang
- [x] Nama: Progremer
- [x] Pembuat: BOBY HRD
- [x] Lambang tipografi: `assets/logo.svg`
- [x] Config ketat (semua ask): `config/opencode.jsonc`
- [x] Config mix (contoh): `config/opencode-mix.jsonc`
- [x] Upstream OpenCode di-clone: `upstream-opencode/` (read-only referensi)
- [ ] Audit titik permission/branding/schema (sedang berjalan)
- [ ] Rencana patch rebrand konkret (setelah audit)

## Langkah berikutnya (aman)
1. **Ambil hasil audit** -> daftar file pasti yang diubah.
2. **Buat cabang kerja/folder fork** (jangan ubah upstream langsung).
3. **Rebrand minimal dulu**: nama tampil "Progremer", identitas, logo, config default ask.
4. **Jaga lisensi MIT**: pertahankan LICENSE + tambahkan NOTICE atribusi OpenCode.
5. **Uji**: build/run lokal (gratis), cek permission prompt muncul, cek tidak ada klaim afiliasi.
6. **Baru perluas**: packaging/distribusi gratis (GitHub Releases/APK langsung).

## Yang tidak boleh (anti-blunder)
- Jangan ubah upstream langsung tanpa salinan/cabang.
- Jangan default ke allow-all.
- Jangan hapus lisensi MIT/atribusi.
- Jangan pakai layanan berbayar.

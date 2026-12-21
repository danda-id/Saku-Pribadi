# Saku Pribadi — PWA Pengeluaran & Katalog Harga

Aplikasi web Progressive Web App (PWA) yang rapi, minimalis, dan offline-first untuk mencatat pengeluaran pribadi serta menyimpan katalog patokan harga barang kebutuhan sehari-hari.

## Struktur File
- `index.html` — Aplikasi utama (HTML, CSS, dan JavaScript terpadu)
- `manifest.json` — Konfigurasi PWA (Add to Home Screen)
- `service-worker.js` — Cache offline-first agar tetap jalan tanpa internet
- `icon-192.svg` & `icon-512.svg` — Ikon aplikasi minimalis Deep Sage Green
- `schema.sql` — Skema tabel & keamanan RLS untuk Supabase

## 1. Menghubungkan ke Supabase (Gratis)
1. Buka [supabase.com](https://supabase.com) lalu buat proyek baru gratis (pilih region **Singapore** agar cepat dari Indonesia).
2. Di dashboard proyek, buka menu **SQL Editor → New Query**.
3. Salin seluruh isi file `schema.sql`, tempel ke editor, lalu klik **Run**.
4. Buka menu **Project Settings → API**:
   - Salin **Project URL** (contoh: `https://xxxxx.supabase.co`).
   - Salin **anon / public key**.
5. Buka aplikasi **Saku Pribadi**, klik tombol status **Lokal** di pojok kanan atas:
   - Tempel **Project URL** dan **Anon Public Key**, lalu klik **Simpan Konfigurasi Supabase**.
   - Masukkan email dan password Anda lalu klik **Daftar** (atau **Masuk** jika sudah punya akun).
   - Catatan: Anda juga bisa mematikan konfirmasi email sementara di *Authentication → Providers → Email → Confirm email* agar bisa langsung login tanpa verifikasi email.

## 2. Deploy Gratis ke Vercel atau GitHub Pages

### Opsi A: GitHub Pages
1. Buat repository baru di GitHub (misal: `saku-pribadi`).
2. Upload seluruh file di folder ini (`index.html`, `manifest.json`, `service-worker.js`, `icon-192.svg`, `icon-512.svg`) ke root repository.
3. Masuk ke **Settings → Pages**.
4. Pada bagian **Build and deployment**, pilih Source: **Deploy from a branch**, Branch: **main** / **(root)**, lalu klik **Save**.
5. Dalam 1–2 menit, aplikasi dapat diakses di `https://<username>.github.io/saku-pribadi/`.

### Opsi B: Vercel
1. Login ke [vercel.com](https://vercel.com) dengan akun GitHub.
2. Klik **Add New → Project**, pilih repository `saku-pribadi`.
3. Biarkan pengaturan default (Framework Preset: **Other**), lalu klik **Deploy**.
4. Aplikasi langsung online via HTTPS dan mendukung instalasi PWA penuh.

## 3. Install di HP & Laptop (Add to Home Screen)
- **Android (Chrome):** Buka URL aplikasi → ketuk menu titik tiga `⋮` → pilih **Install app** / **Tambahkan ke layar utama**.
- **iPhone (Safari):** Buka URL aplikasi → ketuk ikon **Share** → pilih **Add to Home Screen**.
- **Laptop (Chrome / Edge):** Buka URL aplikasi → klik ikon install di sisi kanan address bar.

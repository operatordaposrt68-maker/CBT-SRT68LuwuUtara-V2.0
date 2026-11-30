# ASAS CBT SRT 68 — SMP Kelas 7 & 8A (V4.5)

Aplikasi CBT khusus jenjang **SMP Kelas 7 & 8A** untuk mempermudah pengawasan Proktor, pemisahan akses siswa, serta rekap nilai Wali Kelas.

## Ringkasan Data Terintegrasi
- **Kelas:** SMP Kelas 7, SMP Kelas 8A (2 kelas)
- **Jumlah Siswa:** 22 peserta
- **Wali Kelas:** 2 akun
- **Guru:** 15 akun
- **Akun Proktor Khusus:** `proktor.78a` / password `123`
- **Akun Admin:** `admin` / `123` dan `Fajar` / `123`
- **Token Default:** `SMP78A`
- **Jadwal Sesi:** 11 sesi ujian + 1 ruang (`Ruang Ujian SMP 7 & 8A`)
- **Bank Soal:** 24 mata pelajaran (950 butir soal + 25 file gambar)
- **Rumus Penilaian:** `Nilai Akhir = (Total Poin Didapat / Poin Keseluruhan) × 100`

## Cara Deploy (Supabase + Vercel / GitHub)
1. Buat project Supabase khusus untuk **SMP Kelas 7 & 8A** (agar database terpisah dari 3 jenjang lainnya).
2. Buka **Supabase -> Project Settings -> API**, salin `Project URL` dan `anon public key`, lalu masukkan ke baris 5–6 file **`shared-cbt.js`**.
3. Buka **Supabase -> SQL Editor -> New Query**, jalankan berurutan:
   - `supabase-schema.sql`
   - `seed-1-master-2-smp-kelas-7-8a.sql`
   - Semua file `seed-2-soal-2-smp-kelas-7-8a-bagian-*.sql` (4 file)
4. Unggah seluruh folder ini ke repositori GitHub dan hubungkan ke **Vercel** (1 project Vercel per jenjang).

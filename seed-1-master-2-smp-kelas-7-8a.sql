-- ============================================================================
-- SEED BAGIAN 1: PENGATURAN, KELAS, PENGGUNA & SESI — SMP Kelas 7 & 8A
-- Total: 2 Kelas | 2 Wali Kelas | 15 Guru | 22 Siswa | 1 Proktor | 11 Sesi
-- Jalankan di Supabase -> SQL Editor -> New Query -> Run (setelah supabase-schema.sql)
-- ============================================================================

INSERT INTO public.cbt_settings (id, exam_title, subject, duration_minutes, active_token, subjects_list, active_subjects, subjects_meta) VALUES (
  1, 'ASAS CBT SRT 68 — SMP Kelas 7 & 8A', 'IPA SMP 7', 90, 'SMP78A',
  '["IPA SMP 7", "IPA SMP 8", "Informatika SMP 7", "Informatika SMP 8", "Bahasa Inggris SMP 7", "Bahasa Inggris SMP 8", "PJOK SMP 7", "PJOK SMP 8", "Matematika SMP 7", "Matematika SMP 8", "KKA SMP 7", "KKA SMP 8", "IPS 7", "IPS 8", "Seni Budaya", "Prakarya 7", "Prakarya 8", "Bahasa Indonesia SMP 7", "Bahasa Indonesia SMP 8", "Pendidikan Pancasila SMP 7", "Pendidikan Pancasila SMP 8", "Pendidikan Agama Islam SMP", "Pendidikan Agama Kristen", "Pendidikan Agama Hindu"]'::jsonb,
  '["IPA SMP 7"]'::jsonb,
  '{"IPA SMP 7": {"code": "20261101-07", "level": "SMP Kelas 7"}, "IPA SMP 8": {"code": "20261101-08", "level": "SMP Kelas 8"}, "Informatika SMP 7": {"code": "20261104-07", "level": "SMP Kelas 7"}, "Informatika SMP 8": {"code": "20261104-08", "level": "SMP Kelas 8"}, "Bahasa Inggris SMP 7": {"code": "20261106-07", "level": "SMP Kelas 7"}, "Bahasa Inggris SMP 8": {"code": "20261106-08", "level": "SMP Kelas 8"}, "PJOK SMP 7": {"code": "20261108-07", "level": "SMP Kelas 7"}, "PJOK SMP 8": {"code": "20261108-08", "level": "SMP Kelas 8"}, "Matematika SMP 7": {"code": "20261110-07", "level": "SMP Kelas 7"}, "Matematika SMP 8": {"code": "20261110-08", "level": "SMP Kelas 8"}, "KKA SMP 7": {"code": "20261112-07", "level": "SMP Kelas 7"}, "KKA SMP 8": {"code": "20261112-08", "level": "SMP Kelas 8"}, "IPS 7": {"code": "20261113-07", "level": "SMP Kelas 7"}, "IPS 8": {"code": "20261113-08", "level": "SMP Kelas 8"}, "Seni Budaya": {"code": "20261114", "level": "Semua Jenjang"}, "Prakarya 7": {"code": "20261115-07", "level": "SMP Kelas 7"}, "Prakarya 8": {"code": "20261115-08", "level": "SMP Kelas 8"}, "Bahasa Indonesia SMP 7": {"code": "20261117-07", "level": "SMP Kelas 7"}, "Bahasa Indonesia SMP 8": {"code": "20261117-08", "level": "SMP Kelas 8"}, "Pendidikan Pancasila SMP 7": {"code": "20261119-07", "level": "SMP Kelas 7"}, "Pendidikan Pancasila SMP 8": {"code": "20261119-08", "level": "SMP Kelas 8"}, "Pendidikan Agama Islam SMP": {"code": "20261121", "level": "SMP (Kelas 7-9)"}, "Pendidikan Agama Kristen": {"code": "20261122", "level": "Semua Jenjang"}, "Pendidikan Agama Hindu": {"code": "20261123", "level": "Semua Jenjang"}}'::jsonb
) ON CONFLICT (id) DO UPDATE SET exam_title=EXCLUDED.exam_title, subject=EXCLUDED.subject, active_token=EXCLUDED.active_token, subjects_list=EXCLUDED.subjects_list, active_subjects=EXCLUDED.active_subjects, subjects_meta=EXCLUDED.subjects_meta;

-- Master Kelas
INSERT INTO public.cbt_classes (id_kelas, nama_kelas, wali_kelas_username, wali_kelas_name, keterangan) VALUES
  ('KLS-SMP-KELAS-7', 'SMP Kelas 7', 'SMP199808152025212103', 'Anggi Agustin Wahyundari, S.Pd., Gr.', 'SMP Kelas 7'),
  ('KLS-SMP-KELAS-8A', 'SMP Kelas 8A', 'SMP199708282025212127', 'Irmawati, S.Pd., Gr.', 'SMP Kelas 8A')
ON CONFLICT (id_kelas) DO UPDATE SET nama_kelas=EXCLUDED.nama_kelas, wali_kelas_username=EXCLUDED.wali_kelas_username, wali_kelas_name=EXCLUDED.wali_kelas_name, keterangan=EXCLUDED.keterangan;

-- Akun Pengguna (Admin, Proktor, Guru, Wali Kelas, Siswa)
INSERT INTO public.cbt_users (id, username, password, name, role, kelas, id_kelas, sesi, ruang) VALUES
  ('USR_ADMIN_1', 'admin', '123', 'Administrator Utama', 'Admin', 'Panitia SMP Kelas 7 & 8A', '-', '-', '-'),
  ('USR_ADMIN_FAJAR', 'Fajar', '123', 'Fajar Jamal, S.T., Gr.', 'Admin', 'Admin & Proktor SMP Kelas 7 & 8A', '-', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_PROK_78A', 'proktor.78a', '123', 'Proktor Ruang SMP 7 & 8A', 'Proktor', 'Pengawas SMP Kelas 7 & 8A', '-', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_GURU_199710282026211032', '199710282026211032', 'cbt123', 'Fajar Jamal, S.T., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_200103272025212044', '200103272025212044', 'cbt123', 'Ikha Indawati, S.Pd. Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199810282026211021', '199810282026211021', 'cbt123', 'Dandi Makmur, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_200007242026212005', '200007242026212005', 'cbt123', 'Dewa Agung Ayu Parwati, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199804032026211016', '199804032026211016', 'cbt124', 'Rabyeliya Ari Permana, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_200103122025211029', '200103122025211029', 'cbt123', 'M. Naimul Masykuri, S.Psi., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_200002012025211054', '200002012025211054', 'cbt126', 'Muhammad Muchlis Zakki Anwar, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199709172025212107', '199709172025212107', 'cbt127', 'Septi Dwi Alifah, S.Si., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_200004242025212113', '200004242025212113', 'cbt128', 'Wahdania Rawiona, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199708282025212127', '199708282025212127', 'cbt129', 'Irmawati, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199907222026212001', '199907222026212001', 'cbt130', 'Ine Suari, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199907262025212088', '199907262025212088', 'cbt131', 'Fitriani, S.Pd., Gr', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199511052025212123', '199511052025212123', 'cbt132', 'Muallimatun Nisa'', S. Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199803072025212097', '199803072025212097', 'cbt133', 'Marni Marlince Lakapu, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_GURU_199808152025212103', '199808152025212103', 'cbt134', 'Anggi Agustin Wahyundari, S.Pd., Gr.', 'Guru', '-', '-', '-', '-'),
  ('USR_WALI_SMP199808152025212103', 'SMP199808152025212103', 'cbt1238', 'Anggi Agustin Wahyundari, S.Pd., Gr.', 'Wali Kelas', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', '-', '-'),
  ('USR_WALI_SMP199708282025212127', 'SMP199708282025212127', 'cbt1239', 'Irmawati, S.Pd., Gr.', 'Wali Kelas', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', '-', '-'),
  ('USR_SISWA_20261121', '20261121', '12345621', 'ARDILLA NURAZIZAH', 'Siswa', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261122', '20261122', '12345622', 'DELA NUR AS-ZAHRA', 'Siswa', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261123', '20261123', '12345623', 'MUH. REFKY SAPUTRA', 'Siswa', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261124', '20261124', '12345624', 'MUHAMMAD DAVID', 'Siswa', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261125', '20261125', '12345625', 'FINI AULYANI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261126', '20261126', '12345626', 'GALANG', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261127', '20261127', '12345627', 'INDRA SAPUTRA', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261128', '20261128', '12345628', 'IRSYAD MUAYYAD', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261129', '20261129', '12345629', 'JIAN ANJAYANI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261130', '20261130', '12345630', 'LATIPA AENI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261131', '20261131', '12345631', 'MELGI RANTE PASANG', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261132', '20261132', '12345632', 'MUH. AYYUB', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261133', '20261133', '12345633', 'MUHAMMAD AFRIAN SHA', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261134', '20261134', '12345634', 'MUHAMMAD SAPRI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261135', '20261135', '12345635', 'NABILA RAMADHANI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261136', '20261136', '12345636', 'NAYVA VABYA', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261137', '20261137', '12345637', 'NUR SAQINA', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261138', '20261138', '12345638', 'NUR SIFATULLAILI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261139', '20261139', '12345639', 'PADILA RAHMAWATI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261140', '20261140', '12345640', 'PITRI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261141', '20261141', '12345641', 'SINTA SEPANG', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A'),
  ('USR_SISWA_20261142', '20261142', '12345642', 'WILDAYANTI', 'Siswa', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Sesi 1 - Senin, 30 November 2026 (07:30 - 09:00)', 'Ruang Ujian SMP 7 & 8A')
ON CONFLICT (username) DO UPDATE SET password=EXCLUDED.password, name=EXCLUDED.name, role=EXCLUDED.role, kelas=EXCLUDED.kelas, id_kelas=EXCLUDED.id_kelas, sesi=EXCLUDED.sesi, ruang=EXCLUDED.ruang;

-- Sesi & Ruang Ujian
INSERT INTO public.cbt_exam_spaces (id, category, name, exam_date, exam_day, start_time, end_time, capacity, note, kelas_akses, active_subjects) VALUES
  ('S_SMP78A_20261130_01', 'SESSION', 'Sesi 1', '2026-11-30', 'Senin', '07:30', '09:00', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261130_02', 'SESSION', 'Sesi 2', '2026-11-30', 'Senin', '09:30', '11:00', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261201_03', 'SESSION', 'Sesi 1', '2026-12-01', 'Selasa', '07:00', '08:30', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261201_04', 'SESSION', 'Sesi 2', '2026-12-01', 'Selasa', '08:30', '10:00', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261201_05', 'SESSION', 'Sesi 3', '2026-12-01', 'Selasa', '10:15', '11:45', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261202_06', 'SESSION', 'Sesi 1', '2026-12-02', 'Rabu', '07:30', '09:30', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261202_07', 'SESSION', 'Sesi 2', '2026-12-02', 'Rabu', '10:00', '11:30', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261203_08', 'SESSION', 'Sesi 1', '2026-12-03', 'Kamis', '07:30', '09:00', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261203_09', 'SESSION', 'Sesi 2', '2026-12-03', 'Kamis', '09:30', '11:00', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261204_10', 'SESSION', 'Sesi 1', '2026-12-04', 'Jumat', '07:30', '09:00', 0, '-', 'ALL', '[]'::jsonb),
  ('S_SMP78A_20261204_11', 'SESSION', 'Sesi 2', '2026-12-04', 'Jumat', '09:30', '11:00', 0, '-', 'ALL', '[]'::jsonb),
  ('R_78A_1', 'ROOM', 'Ruang Ujian SMP 7 & 8A', NULL, NULL, NULL, NULL, 30, 'Khusus SMP Kelas 7 & 8A', 'ALL', '[]'::jsonb)
ON CONFLICT (id) DO UPDATE SET name=EXCLUDED.name, exam_date=EXCLUDED.exam_date, exam_day=EXCLUDED.exam_day, start_time=EXCLUDED.start_time, end_time=EXCLUDED.end_time, capacity=EXCLUDED.capacity, note=EXCLUDED.note, kelas_akses=EXCLUDED.kelas_akses;

-- Inisialisasi Sesi Ujian Peserta (22 Siswa - Status Siap Ujian)
INSERT INTO public.cbt_sessions (student_id, name, kelas, id_kelas, ruang, status) VALUES
  ('20261121', 'ARDILLA NURAZIZAH', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261122', 'DELA NUR AS-ZAHRA', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261123', 'MUH. REFKY SAPUTRA', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261124', 'MUHAMMAD DAVID', 'SMP Kelas 7', 'KLS-SMP-KELAS-7', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261125', 'FINI AULYANI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261126', 'GALANG', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261127', 'INDRA SAPUTRA', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261128', 'IRSYAD MUAYYAD', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261129', 'JIAN ANJAYANI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261130', 'LATIPA AENI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261131', 'MELGI RANTE PASANG', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261132', 'MUH. AYYUB', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261133', 'MUHAMMAD AFRIAN SHA', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261134', 'MUHAMMAD SAPRI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261135', 'NABILA RAMADHANI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261136', 'NAYVA VABYA', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261137', 'NUR SAQINA', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261138', 'NUR SIFATULLAILI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261139', 'PADILA RAHMAWATI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261140', 'PITRI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261141', 'SINTA SEPANG', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian'),
  ('20261142', 'WILDAYANTI', 'SMP Kelas 8A', 'KLS-SMP-KELAS-8A', 'Ruang Ujian SMP 7 & 8A', 'Siap Ujian')
ON CONFLICT (student_id) DO UPDATE SET name=EXCLUDED.name, kelas=EXCLUDED.kelas, id_kelas=EXCLUDED.id_kelas, ruang=EXCLUDED.ruang;

---
title: Catatan perubahan
group: reference
order: 5
summary: Riwayat rilis: 2.1.0 (tone dan tooltip icon button, aksi baris), 2.0.3 (nilai asp-for), 2.0.2 (instalasi offline), 2.0.1 (NuGet), 2.0.0 dan 1.0.0.
---

Format mengikuti [Keep a Changelog](https://keepachangelog.com/id-ID/1.1.0/). Versi mengikuti SemVer: perubahan token atau class yang memaksa proyek mengubah markup menaikkan versi mayor. Teks yang sama ada di `CHANGELOG.md` di akar repositori (bahasa Inggris).

## 2.1.0 - 10 Des 2026

### Diubah

- Tone kini tampak pada icon button standard dan outlined. `btn-primary`, `btn-info`, `btn-success`, `btn-warning`, `btn-error`, `btn-neutral`, dan `btn-accent` mewarnai ikon, layer hover, tekan, dan terpilih, serta focus ring untuk tone status; outlined mencampur tepinya dari tone. Sebelumnya hanya icon button tonal dan filled yang menampilkan tone, sehingga aplikasi yang sudah memberi tone pada icon button standard atau outlined akan melihat warnanya berubah. Ikon bertone terukur 4,3:1 atau lebih di kedua tema. Lihat [Icon button](./icon-button.md#tone).
- `<ds-icon-button>` menampilkan tooltip DS secara bawaan: ia menulis `data-ds-tooltip` (label) dan `data-ds-tooltip-named` di samping `aria-label`, dan tidak lagi menulis `title` native. Dengan `disabled-reason` tooltip menampilkan label dan alasannya; `aria-disabled` dan deskripsinya tetap ada. `tooltip="false"` mengembalikan `title` native, dan `title` yang ditulis pada elemen menjadi teks tooltip.
- Periksa saat memperbarui: (1) tes atau snapshot yang memeriksa `title=` pada `<ds-icon-button>` harus memeriksa `data-ds-tooltip`; (2) halaman yang tidak memuat `ds.js` tidak lagi menampilkan label saat hover (`aria-label` tetap ada), jadi tambahkan `ds.js` atau set `tooltip="false"`; (3) class tone pada icon button standard dan outlined kini mengubah warna.

### Ditambahkan

- `tooltip`, `tooltip-placement`, dan `tooltip-kbd` pada `<ds-icon-button>`.
- `tone="primary"` pada `<ds-icon-button>` dan `<ds-button>`; menghasilkan `btn-primary` (sebelumnya tidak menghasilkan class apa pun).
- `<ds-row-actions label="…">` merender `div.ds-row-actions` dengan `role="group"` dan label sebagai namanya. [Table](./table.md#aksi-baris) dan [Data table](./data-table.md) mendokumentasikan pola aksi baris: icon button kecil dengan tone dan tooltip, paling banyak 3 atau 4, menu untuk sisanya, aksi POST di dalam `form`.
- `NavItem.Key` (opsional, parameter terakhir): `_DsSidebarNav` menulisnya sebagai `data-ds-nav-key` pada tautan, sehingga skrip bisa memperbarui badge langsung seperti jumlah alarm. Pemanggilan tetap terkompilasi tanpa perubahan dan konstruktor 2.0.x tetap ada, sehingga assembly yang dibangun terhadap 2.0.x tetap berjalan; dekonstruksi posisional `NavItem` kini memiliki 8 elemen. Lihat [Sidebar](./sidebar.md#javascript).
- Contoh Razor punya kolom aksi dengan icon button.

### Diperbaiki

- `.ds-row-actions` tidak lagi memberi padding pada tombol persegi dan icon button (`btn-square`, `btn-circle`, `.ds-icon-button`), sehingga tetap persegi. `form` di dalamnya tidak memakan ruang sendiri.
- Di layar 640px atau lebih sempit, tempat baris `.ds-table` dan `.ds-list-table` menjadi kartu, sel aksi kini selebar kartu dan tombolnya mulai dari tepi baca. Sebelumnya sel itu tetap selebar kolom 1% milik tabel, sehingga dari beberapa tombol hanya yang terakhir yang terlihat.
- Menyertakan 2.0.3 (`<ds-field asp-for>` menulis nilai model ke kontrol), yang sudah ada di feed Citia tetapi belum punya rilis GitHub.

## 2.0.3 - 25 Nov 2026

### Diperbaiki

- `<ds-field asp-for>` kini menulis nilai model ke kontrol teks, angka, tanggal dan waktu. Formulir ubah untuk data yang sudah ada sebelumnya tampil kosong, sehingga field wajib gagal validasi saat disimpan. Angka ditulis dengan titik desimal (kontrol angka adalah input teks), tanggal dan waktu dalam format ISO; nilai yang dikirim tetap didahulukan.

## 2.0.2 - 4 Nov 2026

### Diperbaiki

- `ds.css` jadi (opsi instalasi A) sekarang berisi setiap class daisyUI yang dipakai pustaka dan dokumentasi. Sebelumnya file ini dibangun tanpa memindai markup apa pun, sehingga daisyUI 5 tidak menyertakan `.btn-sm`, `.btn-ghost`, `.badge`, `.card`, `.menu`, `.kbd`, `.tooltip`, `.dropdown`, border `.input`, dan lainnya. Aplikasi dengan build Tailwind sendiri (opsi B) tidak terdampak.
- Command palette hanya menerima tautan `http:` dan `https:` (relatif atau absolut) dari hasil `data-ds-command-source`. Tautan `javascript:` atau `data:` di JSON dibuang, bukan dijadikan item yang bisa diklik.

### Ditambahkan

- Instalasi tanpa feed Citia: `install-citia-ds.ps1` menyalin paket ke repositori aplikasi (`packages/`) dan mengarahkan `nuget.config` ke sana, jadi clone dan build server bisa restore tanpa jaringan. Lihat [Instalasi](./installation.md#offline).
- Setiap rilis di GitHub membawa paket, zip offline (paket + installer), dan zip statis (CSS, JavaScript, font, dan ikon dengan path relatif) untuk halaman yang tidak memakai Razor.
- Smoke test memeriksa class daisyUI di `ds.css`, dan bisa menjalankan installer di mesin simulasi tanpa internet.

## 2.0.1 - 4 Nov 2026

Versi pertama yang diterbitkan sebagai paket NuGet untuk semua aplikasi Citia; lihat [Rilis dan pembaruan](./releases.md).

### Diperbaiki

- `<partial name="_DsHead" />` tanpa model tidak lagi error di halaman yang punya model sendiri (setiap Razor Page dengan `PageModel`). Partial ini sekarang menerima model apa pun dan memakai `HeadOptions` bawaan.

### Ditambahkan

- Metadata paket: readme, URL proyek, tag, dan tautan catatan rilis, tampil di feed NuGet.
- `tools/smoke-test.ps1`: memasang paket hasil pack ke aplikasi Razor Pages baru lalu memeriksa render, aset, bahasa, validasi, dan toast, di mode Development dan sebagai aplikasi hasil publish.
- Feed NuGet Citia di `https://design.citia-engineering.com/nuget/v3/index.json`, dilayani situs dokumentasi. `tools/release.ps1` memeriksa changelog, kontras, dan smoke test sebelum menerbitkan; `tools/deploy-site.ps1` men-deploy situs.

### Diubah

- Situs dokumentasi menampilkan versi paket yang dipakainya, jadi versi situs dan paket tidak bisa berbeda.

## 2.0.0 - 2 Nov 2026

Versi 2 mengubah pustaka hasil ekstraksi dari satu produk menjadi sistem desain universal untuk ASP.NET Core (.NET 10). Tidak ada perubahan merusak yang disengaja; lihat [Migrasi dari v1](./migration-v1.md).

### Ditambahkan

- Katalog komponen lengkap yang mencakup shadcn/ui, Material 3, Tailwind UI application UI, dan daisyUI 5: aksi, field teks dan pilihan, pemilih, unggah, tampilan data, umpan balik, overlay, navigasi, dan tata letak. Lihat [Cakupan](./coverage.md).
- Bahasa Inggris dan Indonesia di semua tempat: dokumentasi, string C# (`DsText`, `Fmt` yang peka culture), dan JavaScript (`addMessages`, `locale`).
- Token: peran tipe, state layer, motion spring dan enter, ukuran target, skala z-index, `--ds-focus`.
- Matriks state di setiap komponen: pointer, keyboard, pilihan, disclosure, ketersediaan, validasi, aktivitas, konten, drag, varian, dan lingkungan.
- JavaScript: satu modul per keluarga, API `DS` (`init`, `configure`, `addMessages`, `theme`, `toast`, `confirm`, `guard`, dan lainnya), event `ds:*`, dan `DS.init(root)` untuk pembaruan parsial.
- Preferensi pengguna di `accessibility.css`: gerak berkurang, transparansi berkurang, kontras lebih, warna paksa.
- Dukungan kanan-ke-kiri lewat properti logis.
- Dokumentasi: mulai, fondasi, halaman komponen, pola (halaman, form, data, alur kerja, umpan balik), konten (menulis, suara dan nada), dan referensi (JavaScript, Razor dan C#, cakupan, migrasi).
- Jauh lebih banyak tag helper dan partial; lihat [API Razor dan C#](./razor-api.md).

### Diubah

- Tema bernama `light` dan `dark`; `tps` dan `tps-dark` tetap sebagai alias.
- Slug dokumentasi berbahasa Inggris; alamat versi 1 dialihkan.
- Semua contoh dan teks netral domain; token ilustrasi tangki dan contoh khusus TPS dihapus.
- Bawaan `HeadOptions` menjadi `light` dan `dark`.

### Diperbaiki

- Warna cincin fokus selalu minimal 3:1 terhadap kedua permukaan.

## 1.0.0 - 2 Nov 2026

Rilis pertama, diekstrak dari INTEGRA TPS Integration (branch `feature/tps-integration`, commit `88cd8e4`).

### Ditambahkan

- Token DTCG di `tokens/tokens.json`: palet primitif, tema terang dan gelap, 17 peran tipografi, spasi, radius, border, bayangan, ukuran, z-index, motion, dan opasitas.
- `tools/tokens.cs` (.NET 10, satu berkas): membangun keluaran CSS, JSON, ikon, dan referensi serta memeriksa pasangan kontras WCAG.
- `tools/css.ps1`: Tailwind CSS standalone dan daisyUI dengan verifikasi SHA-256, Windows dan Linux, tanpa Node.js.
- Razor Class Library `Citia.DesignSystem`: tag helper `ds-icon`, `ds-pill`, `ds-tag`, `ds-empty`; partial `_DsHead`, `_DsScripts`, `_DsIconSprite`, `_DsToast`, `_DsConfirmDialog`, `_DsLeaveDialog`, `_DsPager`, `_DsSortHeader`, `_DsPageSize`, `_DsSidebarNav`; helper `Icon`, `Tone`, `ToastMessage`, `ListSort`, `ListPage<T>`, `QueryUrl`, `NavModel`, `Avatar`, `Fmt`, `Wib`.
- CSS komponen `ds-*` dan `ds.css` jadi untuk aplikasi tanpa Tailwind.
- `ds.js`: tema tiga mode, sidebar ringkas, grup navigasi, drawer, tautan kembali, dialog dan konfirmasi, toast, guard perubahan, kunci export, salin, tombol password, kirim otomatis, kirim sekali, kolom tabel tersemat, baris pohon, combobox ARIA.
- 73 ikon, font variabel Manrope, dan kalender Cally.
- Situs dokumentasi ASP.NET Core Razor Pages dengan scroll tracker, tema terang dan gelap, pencarian, dan pratinjau langsung.

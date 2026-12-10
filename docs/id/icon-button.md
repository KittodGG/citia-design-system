---
title: Icon button
group: components
category: actions
order: 4
summary: Button persegi atau bulat yang hanya menampilkan ikon. Empat gaya, tujuh tone, lima ukuran, slot badge, tooltip DS, dan nama yang bisa diakses.
source: TPS app.css .ds-icon-btn, .ds-chrome-btn
---

Icon button mengganti label dengan ikon bila maknanya sudah dikenal dan ruang sempit: tutup, salin, segarkan, lainnya. Ia selalu punya nama yang bisa diakses dan tooltip. Pakai [button](./button.md) bertulisan bila aksinya baru bagi pengguna, [toggle](./toggle.md) bila icon button menyala dan mati, dan [floating action button](./fab.md) untuk satu aksi utama sebuah layar.

## Contoh

### Gaya

Standard hanya ikon. Filled, tonal, dan outlined menambah penekanan sesuai urutan itu.

```html preview title="Standard, filled, tonal, outlined"
<div class="ds-actions is-start">
  <button type="button" class="ds-icon-button" aria-label="Ubah faktur" data-ds-tooltip="Ubah faktur" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button>
  <button type="button" class="ds-icon-button is-filled" aria-label="Tambah baris item" data-ds-tooltip="Tambah baris item" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-plus"></use></svg></button>
  <button type="button" class="ds-icon-button is-tonal" aria-label="Bagikan" data-ds-tooltip="Bagikan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-share"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined" aria-label="Unduh PDF" data-ds-tooltip="Unduh PDF" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-download"></use></svg></button>
  <button type="button" class="ds-icon-button is-tonal is-danger" aria-label="Hapus draft" data-ds-tooltip="Hapus draft" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button>
</div>
```

### Tone

Class tone `btn-*` mewarnai setiap gaya: ikon pada standard dan outlined (serta tepi outlined), tint pada tonal, dan isian pada filled. Layer hover, tekan, dan terpilih memakai warna yang sama, dan tone status (info, success, warning, error) juga menggambar focus ring dengan warnanya. Sampai versi 2.0 tone hanya tampak pada tonal dan filled. `btn-accent` memakai teal tenang yang sama dengan `btn-primary` untuk ikon, layer, tepi, dan tint tonal, sehingga hanya berbeda dari primary saat `is-filled` (isian aksen).

```html preview title="Tone dan gaya"
<div style="overflow-x:auto"><table style="border-collapse:separate;border-spacing:.5rem .5rem;font-size:.8125rem"><thead><tr><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Tone</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Standard</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Outlined</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Tonal</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Filled</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Focus</th></tr></thead><tbody>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Bawaan</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Primary</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-primary" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-primary" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-primary" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-primary" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-primary" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Accent</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-accent" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-accent" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-accent" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-accent" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-accent" aria-label="Ubah" data-ds-tooltip="Ubah" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Info</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-info" aria-label="Detail" data-ds-tooltip="Detail" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-info" aria-label="Detail" data-ds-tooltip="Detail" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-info" aria-label="Detail" data-ds-tooltip="Detail" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-info" aria-label="Detail" data-ds-tooltip="Detail" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-info" aria-label="Detail" data-ds-tooltip="Detail" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-info"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Success</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-success" aria-label="Aktifkan" data-ds-tooltip="Aktifkan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-success" aria-label="Aktifkan" data-ds-tooltip="Aktifkan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-success" aria-label="Aktifkan" data-ds-tooltip="Aktifkan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-success" aria-label="Aktifkan" data-ds-tooltip="Aktifkan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-success" aria-label="Aktifkan" data-ds-tooltip="Aktifkan" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-check-circle"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Warning</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-warning" aria-label="Arsipkan" data-ds-tooltip="Arsipkan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-warning" aria-label="Arsipkan" data-ds-tooltip="Arsipkan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-warning" aria-label="Arsipkan" data-ds-tooltip="Arsipkan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-warning" aria-label="Arsipkan" data-ds-tooltip="Arsipkan" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-warning" aria-label="Arsipkan" data-ds-tooltip="Arsipkan" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-archive"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Error</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-error" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined btn-error" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal btn-error" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled btn-error" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm btn-error" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Bahaya</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-danger" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-outlined is-danger" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-tonal is-danger" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-filled is-danger" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm is-danger" aria-label="Hapus" data-ds-tooltip="Hapus" data-ds-tooltip-named data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td></tr>
</tbody></table></div>
```

Pilih tone menurut akibat aksinya, bukan menurut pentingnya:

| Tone | Class | Aksi |
| --- | --- | --- |
| Neutral | tanpa class (atau `btn-neutral`) | Lihat, salin, pindahkan, unduh, lainnya |
| Primary | `btn-primary` | Ubah, aksi utama sebuah baris |
| Info | `btn-info` | Detail, riwayat, bantuan |
| Warning | `btn-warning` | Berisiko tetapi bisa dibatalkan: arsipkan, tangguhkan, setel ulang |
| Success | `btn-success` | Aktifkan, setujui, pulihkan |
| Error | `btn-error` atau `is-danger` | Nonaktifkan, hapus, cabut; selalu dengan konfirmasi |

`is-success` bukan tone: pada button apa pun class itu adalah kilasan berhasil (ikon centang selama 1,6 sampai 2 detik).

### Ukuran dan bentuk

`is-xs` 28px, `is-sm` 32px, sedang 40px, `is-lg` 48px, `is-xl` 56px. `is-round` membuat lingkaran. Di layar sentuh setiap ukuran punya area sentuh 44px.

```html preview title="Ukuran, persegi dan bulat"
<div class="ds-actions is-start" style="align-items:center">
  <button type="button" class="ds-icon-button is-outlined is-xs" aria-label="Segarkan"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Segarkan"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined" aria-label="Segarkan"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined is-lg" aria-label="Segarkan"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-outlined is-xl" aria-label="Segarkan"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-icon-button is-filled is-round" aria-label="Putar"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-play"></use></svg></button>
  <button type="button" class="ds-icon-button is-tonal is-round is-lg" aria-label="Jeda"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pause"></use></svg></button>
</div>
```

### Badge

Angka atau titik berada di sudut atas. Nama yang bisa diakses memuat angkanya, karena badge sendiri `aria-hidden`.

```html preview title="Badge dan titik"
<div class="ds-actions is-start" style="align-items:center">
  <button type="button" class="ds-icon-button is-outlined" aria-label="Notifikasi, 3 belum dibaca" data-ds-tooltip="Notifikasi" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bell"></use></svg>
    <span class="ds-icon-button__badge" aria-hidden="true">3</span>
  </button>
  <button type="button" class="ds-icon-button is-outlined" aria-label="Pesan, baru" data-ds-tooltip="Pesan" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-mail"></use></svg>
    <span class="ds-icon-button__badge is-dot" aria-hidden="true"></span>
  </button>
  <button type="button" class="ds-icon-button is-outlined" aria-label="Peringatan, 12 perlu perhatian" data-ds-tooltip="Peringatan" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-alert"></use></svg>
    <span class="ds-icon-button__badge is-error" aria-hidden="true">12</span>
  </button>
</div>
```

### Dapat di-toggle

`aria-pressed` mengubahnya menjadi toggle. Gaya terpilih adalah isian tonal dan tepi 2px. Sediakan ikon untuk keadaan ditekan bila membantu.

```html preview title="Ditekan"
<div class="ds-actions is-start">
  <button type="button" class="ds-icon-button is-outlined" data-ds-toggle aria-pressed="false" aria-label="Penanda" data-ds-tooltip="Penanda" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg>
  </button>
  <button type="button" class="ds-icon-button is-outlined" data-ds-toggle aria-pressed="true" aria-label="Bintang" data-ds-tooltip="Bintang" data-ds-tooltip-named>
    <svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-star"></use></svg>
  </button>
</div>
```

### Tooltip

Icon button menampilkan namanya di [tooltip](./tooltip.md) DS setelah hover 500ms dan langsung saat fokus keyboard. Tulis teks yang sama di `aria-label` dan `data-ds-tooltip`, lalu tambahkan `data-ds-tooltip-named` agar tooltip tidak dibacakan dua kali sebagai deskripsi. `<ds-icon-button>` menulis ketiganya dari `label`. `title` native tidak dipakai lagi: muncul terlambat, tidak bisa diberi gaya, dan tidak tampil saat fokus keyboard.

```html preview title="Tooltip, pintasan, posisi, dan alasan"
<div class="ds-actions is-start" style="padding-block:2.5rem">
  <button type="button" class="ds-icon-button" aria-label="Cari" data-ds-tooltip="Cari" data-ds-tooltip-named data-ds-tooltip-kbd="Ctrl K" aria-keyshortcuts="Control+K"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-search"></use></svg></button>
  <button type="button" class="ds-icon-button btn-info" aria-label="Riwayat pembayaran INV-2026-0418" data-ds-tooltip="Riwayat pembayaran INV-2026-0418" data-ds-tooltip-named data-ds-tooltip-placement="bottom"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-history"></use></svg></button>
  <button type="button" class="ds-icon-button btn-error" aria-label="Hapus faktur INV-2026-0418" aria-disabled="true" aria-describedby="ib-reason-0418" data-ds-tooltip-title="Hapus faktur INV-2026-0418" data-ds-tooltip="Faktur lunas tidak bisa dihapus" data-ds-tooltip-named><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button>
  <span id="ib-reason-0418" class="ds-visually-hidden">Faktur lunas tidak bisa dihapus</span>
</div>
```

Icon button yang tidak tersedia tetap memakai `aria-disabled="true"` (tetap bisa difokuskan) dan menampilkan tooltip rich: nama sebagai judul dan alasan sebagai teks. Layar sentuh tidak menampilkan tooltip, jadi pakai ikon yang dikenal orang; nama yang bisa diakses tetap menamai button untuk screen reader.

### Kontrol versi 1

`.ds-icon-btn` (36px, teal tenang, untuk tabel padat) dan `.ds-chrome-btn` (44px, tanpa border, untuk top bar dan dialog) tetap berfungsi dan kini memakai state yang sama.

```html preview title=".ds-icon-btn dan .ds-chrome-btn"
<div class="ds-actions is-start" style="align-items:center">
  <a class="ds-icon-btn" href="#" aria-label="Ubah proyek PRJ-1024" title="Ubah proyek PRJ-1024"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></a>
  <button type="button" class="ds-icon-btn is-danger" aria-label="Hapus proyek PRJ-1024" title="Hapus proyek PRJ-1024"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button>
  <button type="button" class="ds-chrome-btn" aria-label="Kembali" data-ds-back="/"><svg class="ds-icon is-lg" aria-hidden="true"><use href="#ds-icon-arrow-left"></use></svg></button>
  <button type="button" class="ds-chrome-btn" aria-label="Ganti tema" data-ds-theme-toggle><svg class="ds-icon is-lg" aria-hidden="true"><use href="#ds-icon-moon"></use></svg></button>
</div>
```

## State

```html preview title="State icon button"
<div style="overflow-x:auto"><table style="border-collapse:separate;border-spacing:.25rem .5rem;font-size:.8125rem"><thead><tr><th></th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Diam</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Hover</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Focus</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Ditekan</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Terpilih</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Nonaktif</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">aria-disabled</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Memuat</th><th scope="col" style="text-align:start;font-weight:600;padding-inline:.125rem">Berhasil</th></tr></thead><tbody>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Standar</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Tandai" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Tandai" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Tandai" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Tandai" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Tandai" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Tandai" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-sm" aria-label="Tandai" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-success is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Terisi</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Tandai" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Tandai" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Tandai" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Tandai" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Tandai" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Tandai" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-sm" aria-label="Tandai" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-filled is-success is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Tonal</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Tandai" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Tandai" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Tandai" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Tandai" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Tandai" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Tandai" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-sm" aria-label="Tandai" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-success is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Outlined</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Tandai" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Tandai" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Tandai" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Tandai" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Tandai" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Tandai" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-sm" aria-label="Tandai" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-outlined is-success is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Standar, error</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Hapus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Hapus" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Hapus" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Hapus" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Hapus" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Hapus" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Hapus" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-sm" aria-label="Hapus" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button btn-error is-success is-sm" aria-label="Hapus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-trash"></use></svg></button></td></tr>
<tr><th scope="row" style="text-align:start;font-weight:600;white-space:nowrap;vertical-align:middle;padding-inline-end:.5rem">Bahaya</th><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Tandai" data-ds-demo="hover"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Tandai" data-ds-demo="focus"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Tandai" data-ds-demo="pressed"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Tandai" aria-pressed="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Tandai" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Tandai" aria-disabled="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-sm" aria-label="Tandai" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td><td style="vertical-align:middle"><button type="button" class="ds-icon-button is-tonal is-danger is-success is-sm" aria-label="Tandai"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-bookmark"></use></svg></button></td></tr>
</tbody></table></div>
```

```html preview title="State versi 1 dan chrome"
<div class="ds-actions is-start" style="align-items:center">
  <button type="button" class="ds-icon-btn" aria-label="Ubah"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button>
  <button type="button" class="ds-icon-btn" aria-label="Ubah" disabled><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-pencil"></use></svg></button>
  <button type="button" class="ds-icon-btn" aria-label="Menyegarkan" aria-busy="true"><svg class="ds-icon" aria-hidden="true"><use href="#ds-icon-refresh"></use></svg></button>
  <button type="button" class="ds-chrome-btn" aria-label="Menu" aria-expanded="true"><svg class="ds-icon is-lg" aria-hidden="true"><use href="#ds-icon-menu"></use></svg></button>
  <button type="button" class="ds-chrome-btn" aria-label="Menu" disabled><svg class="ds-icon is-lg" aria-hidden="true"><use href="#ds-icon-menu"></use></svg></button>
</div>
```

| State | Pemicu | Tampilan |
| --- | --- | --- |
| Diam | Tidak ada | Standard: hanya ikon. Filled: isian teal. Tonal: tint 12%. Outlined: tepi 1px |
| Hover | Pointer di atas, pada perangkat yang mendukung hover | State layer 6% (10% pada filled); 150ms |
| Focus-visible | Fokus keyboard | Cincin 2px `--ds-focus`, offset 2px; tone info, success, warning, dan error menggambarnya dengan warna tone |
| Pressed | Pointer ditekan | Layer 10% (16% pada filled), skala 0,97 selama 120ms |
| Selected | `aria-pressed="true"` | Isian tonal, warna tone, tepi 2px |
| Disabled | `disabled` | Opasitas 55%, `not-allowed`, tanpa hover atau tekan |
| aria-disabled | `aria-disabled="true"` | Tampilan sama, bisa difokuskan, alasan di tooltip dan deskripsi |
| Loading | `aria-busy="true"` | Spinner menggantikan ikon di kotak yang sama; klik diblokir |
| Berhasil | `.is-success`, `.is-copied` | Hijau tonal dengan ikon centang selama 1,6 sampai 2 detik; `data-ds-copy` menerapkannya |
| Tone | `btn-primary`, `btn-info`, `btn-success`, `btn-warning`, `btn-error`, `btn-neutral`, `btn-accent` | Standard dan outlined: ikon, layer, dan tepi dengan warna teks tone. Tonal: tint tone. Filled: isian tone |
| Danger | `.is-danger` | Warna teks error di setiap state |
| Tooltip | Hover 500ms, fokus keyboard | Label di tooltip DS; tanpa `title` native |
| Reduced motion | `prefers-reduced-motion` | Tanpa skala tekan; spinner menjadi cincin titik-titik |

## Anatomi

- `.ds-icon-button`: kontrolnya (`button`, `a`, `summary`), kotak persegi.
- Gaya: tanpa class (standard), `is-filled`, `is-tonal`, `is-outlined`. Tone: `btn-primary`, `btn-info`, `btn-success`, `btn-warning`, `btn-error`, `btn-neutral`, `btn-accent`, atau `is-danger`. Bukan `is-success`: itu kilasan berhasil.
- Ukuran: `is-xs`, `is-sm`, sedang, `is-lg`, `is-xl`. Bentuk: `is-round`.
- `.ds-icon`: ikonnya (14px, 16px, 18px, 20px, 24px menurut ukuran).
- `.ds-icon-button__badge`: angka atau titik, `is-dot`, `is-error`. Selalu `aria-hidden`.
- Tooltip: `data-ds-tooltip` berisi label, `data-ds-tooltip-named`; opsional `data-ds-tooltip-kbd`, `data-ds-tooltip-placement`.
- Versi 1: `.ds-icon-btn` (36px), `.ds-chrome-btn` (44px).

## Penggunaan

- Pakai ikon yang dikenal orang: tutup, salin, cari, segarkan, lainnya, hapus. Untuk hal lain tulis label.
- Beri setiap icon button `aria-label` yang menyebut aksi dan objeknya ("Hapus faktur INV-2026-0418"), dan teks yang sama di `data-ds-tooltip` beserta `data-ds-tooltip-named`. `<ds-icon-button>` mengerjakan keduanya dari `label`.
- Pilih tone menurut akibat aksinya (lihat Tone). Biarkan sebagian besar icon button netral; warnai paling banyak 2 per baris atau toolbar.
- Jaga target 24px atau lebih di desktop. Utamakan `is-sm` atau sedang; pakai `is-xs` hanya di toolbar padat.
- Tampilkan angka di badge hanya bila kurang dari 100; tulis `99+` di atasnya.
- Jangan pakai icon button untuk aksi terpenting di sebuah halaman; pakai [button](./button.md) bertulisan atau [FAB](./fab.md).
- Jangan mengandalkan warna untuk makna: icon button merah tetap butuh ikon dan nama yang tepat.

## Aksesibilitas

- Nama yang bisa diakses berasal dari `aria-label`. Tooltip DS menampilkan teks yang sama saat hover dan fokus keyboard; `data-ds-tooltip-named` mencegah `tooltip.js` menambahkannya lagi sebagai `aria-describedby`.
- Dengan `aria-disabled`, alasannya menjadi deskripsi tersembunyi (`aria-describedby`) dan baris kedua tooltip.
- Tooltip tidak terbuka di layar sentuh. Nama tetap dibacakan screen reader, tetapi pengguna sentuh yang melihat hanya mendapat ikonnya: pakai ikon yang dikenal orang.
- Badge bersifat dekoratif. Taruh angkanya di nama ("Notifikasi, 3 belum dibaca") agar terdengar oleh screen reader.
- Icon button yang bisa di-toggle memakai `aria-pressed` dan menjaga nama yang sama di kedua state ("Penanda", bukan "Hapus penanda").
- Target sentuh 44px pada `(pointer: coarse)`; ukuran kompak memperluas area sentuh dengan pseudo-element.
- Kontras: ikon 3:1 terhadap latarnya di setiap state, di tema terang dan gelap. Warna teks tone terukur 4,3:1 atau lebih di atas `--color-base-100` dan `--color-base-200`, dan paling sedikit 4:1 di bawah tint hover atau terpilih sebuah baris. Tepi outlined 3:1.

| Tombol | Aksi |
| --- | --- |
| Tab, Shift+Tab | Memindahkan fokus |
| Enter, Space | Mengaktifkan (anchor: hanya Enter) |

## Razor

```cshtml
<ds-icon-button icon="pencil" label="Ubah faktur INV-2026-0418" tone="primary" size="sm" />
<ds-icon-button icon="bell" label="Notifikasi" badge="3" variant="outlined" tooltip-placement="bottom" />
<ds-icon-button icon="trash" label="Hapus draft" variant="tonal" tone="danger" />
<ds-icon-button icon="search" label="Cari" tooltip-kbd="Ctrl K" aria-keyshortcuts="Control+K" />
<ds-icon-button icon="refresh" label="Segarkan" loading="true" />
<ds-icon-button icon="share" label="Bagikan" disabled-reason="Terbitkan proyek dahulu" />
<ds-icon-button icon="x" label="Tutup" tooltip="false" />
```

Baris pertama menghasilkan:

```html
<button class="ds-icon-button is-sm btn-primary" type="button" aria-label="Ubah faktur INV-2026-0418"
        data-ds-tooltip="Ubah faktur INV-2026-0418" data-ds-tooltip-named>
  <svg class="ds-icon" aria-hidden="true">…</svg>
</button>
```

| Atribut | Efek |
| --- | --- |
| `icon`, `label` | Nama ikon dan nama yang bisa diakses (`aria-label`). `label` juga menjadi teks tooltip |
| `variant` | `standard` (bawaan), `filled`, `tonal`, `outlined` |
| `tone` | `primary`, `info`, `success`, `warning`, `danger` (atau `error`), `neutral`, `accent`; menghasilkan class `btn-*` |
| `size` | `xs`, `sm`, `md` (bawaan), `lg`, `xl` |
| `round` | Lingkaran |
| `badge`, `badge-dot` | Angka atau titik; angkanya ditambahkan ke nama yang bisa diakses |
| `pressed` | `aria-pressed` |
| `tooltip` (`bool`, `true`) | Tooltip DS: `data-ds-tooltip` dan `data-ds-tooltip-named`, tanpa `title`. `tooltip="false"` menulis `title` native seperti sebelum 2.1 |
| `tooltip-placement` | `top` (bawaan), `bottom`, `left`, `right`, opsional `-start` atau `-end` |
| `tooltip-kbd` | Pintasan yang tampil setelah teks tooltip; tambahkan `aria-keyshortcuts` untuk pintasan yang benar-benar ada |
| `disabled-reason` | `aria-disabled`, alasan sebagai deskripsi tersembunyi dan sebagai teks tooltip rich di bawah label |
| `loading`, `disabled`, `href` | Seperti pada [button](./button.md) |

`title` yang ditulis pada elemen menjadi teks tooltip, sehingga tidak pernah tampil dua tooltip.

## JavaScript

Icon button memakai API [button](./button.md): `DS.button.loading(el, on)` dan `DS.button.success(el)`. Dengan `data-ds-toggle` kontrol membalik `aria-pressed` dan memicu `ds:toggle:change`. `data-ds-copy` dan `data-ds-copy-text` menyalin teks dan menampilkan state berhasil. Tooltip berasal dari `tooltip.js` (lihat [Tooltip](./tooltip.md)); `DS.tooltip.show(el)` membukanya dari kode.

## Token

`--ds-size-target`, `--ds-size-target-compact`, `--ds-radius-md|lg|full`, `--color-base-content`, `--ds-quiet`, `--ds-primary-text`, `--ds-info-text`, `--ds-success-text`, `--ds-warning-text`, `--ds-error-text`, `--ds-focus`, `--ds-control-border`, `--color-primary`, `--ds-opacity-state-*`, `--ds-opacity-disabled`, `--ds-press-scale`, `--ds-type-micro-size|weight`.

## Native dan daisyUI

`.ds-icon-button` adalah `button` (atau `a`) yang memakai state engine yang sama dengan `.btn`. Ia menerima class tone daisyUI (`btn-primary`, `btn-info`, `btn-success`, `btn-warning`, `btn-error`, `btn-neutral`, `btn-accent`) tetapi bukan class gaya `.btn`: pada icon button, class tone saja mewarnai ikon, dan `is-filled` memberi isian solid. Pakai `is-outlined` dan `is-tonal`, bukan `btn-outline` dan `btn-soft`. `btn btn-ghost btn-square` daisyUI tetap berfungsi; komponen DS menambah gaya filled, tonal, dan outlined, bentuk bulat, slot badge, ukuran, dan tooltip.

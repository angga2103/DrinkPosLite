```json
{
  "$schema_version": "ansor-product-v1",
  "slug": "drinkcafe",
  "categorySlug": "business-enterprise",
  "status": "live",
  "workflowState": "draft",
  "isFeatured": true,
  "version": "v1.0.8",
  "packageSize": "23.0 MB APK",
  "techStack": [
    "Flutter",
    "Dart",
    "SQLite",
    "Riverpod",
    "ESC/POS Bluetooth"
  ],
  "links": {
    "downloadUrl": "https://github.com/angga2103/DrinkPosLite/releases/download/v1.0.8/DrinkPOS-Lite-arm64-v8a.apk",
    "externalUrl": "https://github.com/angga2103/DrinkPosLite/releases/tag/v1.0.8",
    "repoUrl": "https://github.com/angga2103/DrinkPosLite"
  },
  "pricing": {
    "labelId": "Gratis & Tanpa Iklan",
    "labelEn": "Free & Ad-Free"
  },
  "media": {
    "coverUrl": "",
    "iconUrl": "",
    "screenshots": [
      {
        "url": "",
        "altId": "Layar Kasir DrinkCafe dengan Multi-Varian Stepper",
        "altEn": "DrinkCafe POS Screen with Multi-Variant Steppers"
      },
      {
        "url": "",
        "altId": "Pengaturan Dual Printer Bluetooth (Kasir & Dapur)",
        "altEn": "Dual Bluetooth Thermal Printer Settings (Cashier & Kitchen)"
      },
      {
        "url": "",
        "altId": "Ringkasan Pesanan Cepat & Pembayaran Tunai/QRIS",
        "altEn": "Quick Order Review & Cash/QRIS Payment Dialog"
      },
      {
        "url": "",
        "altId": "Sidebar Navigasi Elegan & Halaman Info Developer",
        "altEn": "Clean Navigation Drawer & Developer Info Screen"
      }
    ]
  },
  "id": {
    "title": "DrinkCafe — Kasir Minuman & Cafe Offline",
    "tagline": "Aplikasi kasir 100% offline untuk kedai minuman & cafe dengan dual printer Bluetooth dan stok resep otomatis.",
    "overview": "DrinkCafe (sebelumnya DrinkPOS Lite) adalah aplikasi kasir Point of Sale (POS) berbasis Android yang dirancang khusus untuk kedai minuman kekinian, coffee shop, gerai es teh, boba, dan cafe UMKM. Seluruh data transaksi, resep racikan, stok bahan baku, shift kasir, hingga loyalty pelanggan tersimpan 100% lokal di perangkat tanpa memerlukan koneksi internet maupun biaya langganan bulanan.\n\n## Fitur Unggulan\n- **Multi-Varian Stepper (Skema A)**: Pesan beberapa ukuran sekaligus (misal 3x Regular dan 2x Large) dalam satu popup tanpa bolak-balik.\n- **Dual Printer Bluetooth Otomatis**: Pisahkan **Printer Kasir** (struk konsumen) dan **Printer Dapur / Barista** (tiket racikan tanpa harga) dengan *auto-print* stabil.\n- **Custom Level & Topping per Produk**: Atur level gula, level es, dan topping khusus yang hanya tampil di menu tertentu.\n- **Pemotongan Stok & HPP Berbasis Resep**: Setiap cup terjual otomatis memotong stok bahan baku dan menghitung HPP secara akurat.\n- **Operasional Lengkap**: Buka/tutup shift kasir, tahan pesanan (*park order*), nomor antrean otomatis, loyalty stamp pelanggan (10 cup gratis 1), absensi foto selfie, serta ekspor laporan PDF, Excel XLSX, dan WhatsApp.",
    "problem": "Pelaku usaha minuman UMKM sering mengalami antrean menumpuk karena input varian pesanan berulang-ulang, kesalahan racikan di dapur, stok bahan baku yang tidak terkontrol, serta ketergantungan pada aplikasi kasir online berlangganan.",
    "features": [
      "100% Offline-First dengan database SQLite lokal",
      "Multi-varian stepper dalam satu dialog pesanan",
      "Dual Printer Bluetooth ESC/POS (Kasir & Dapur Auto-Print)",
      "Custom modifier level & topping spesifik per produk",
      "Manajemen resep racikan, HPP, & restok cepat 1-klik",
      "Nomor antrean harian otomatis & tahan pesanan (Park Order)",
      "Sistem loyalty stamp pelanggan & tutup shift kasir",
      "Laporan PDF, Excel XLSX, WhatsApp, & sinkronisasi paket .dpos"
    ],
    "benefits": [
      "Pelayanan kasir jauh lebih cepat saat jam ramai",
      "Barista langsung menerima tiket racikan otomatis di printer dapur",
      "Bebas biaya langganan bulanan dan aman meski tanpa sinyal internet",
      "Pemilik usaha mudah memantau HPP, omzet, dan selisih uang laci"
    ],
    "workflow": "1. Buka Shift Kasir -> 2. Pilih Menu & Atur Jumlah Multi-Varian -> 3. Cek Ringkasan Pesanan & Bayar (Tunai/QRIS) -> 4. Struk Kasir & Tiket Dapur Tercetak Otomatis.",
    "architecture": "Dibangun menggunakan Flutter dan Dart dengan arsitektur *offline-first* memakai database SQLite lokal (`sqflite`), manajemen state Riverpod, pencetakan ESC/POS Bluetooth (`print_bluetooth_thermal`), serta ekspor dokumen PDF/XLSX native.",
    "caseStudy": "### Simulasi Transaksi Multi-Varian Kedai Kopi\n| Varian Menu | Jumlah | Harga Satuan | Subtotal |\n| :--- | :--- | :--- | :--- |\n| Kopi Susu Regular (16oz) | 3 Cup | Rp 15.000 | Rp 45.000 |\n| Kopi Susu Large (22oz) | 2 Cup | Rp 18.000 | Rp 36.000 |\n| **Total Pesanan** | **5 Cup** | - | **Rp 81.000** |",
    "docs": "Unduh berkas APK rilis terbaru melalui tombol di atas, lalu instal langsung di HP Android (update dari versi lama tetap aman tanpa hapus data). Masuk menggunakan akun default lalu atur nama toko di menu `Pengaturan Toko & Logo` dan hubungkan printer di menu `Printer Bluetooth`. Dukungan teknis & donasi pengembang via WhatsApp/DANA/GoPay/ShopeePay: `081775700114`.",
    "changelog": "### v1.0.8\n- Rebrand aplikasi menjadi **DrinkCafe** dengan ikon & logo baru serta font **Plus Jakarta Sans**.\n- Perombakan tampilan sidebar navigasi yang lebih rapi, terkelompok, dan elegan.\n- Penambahan halaman **Info Developer & Donasi** (Mas Angga / Mas Ansor • WA & E-Wallet `081775700114`).\n### v1.0.7\n- Implementasi **Skema A**: Multi-varian stepper dalam satu dialog & layar konfirmasi pesanan sebelum bayar.\n### v1.0.6\n- Dukungan **Dual Printer** (Printer Kasir & Printer Dapur/Barista) dengan *auto-print* anti bentrok.",
    "faq": [
      {
        "q": "Apakah DrinkCafe membutuhkan koneksi internet?",
        "a": "Tidak. DrinkCafe berjalan 100% offline menggunakan database lokal di perangkat Android."
      },
      {
        "q": "Apakah update dari DrinkPOS Lite ke DrinkCafe menghapus data lama?",
        "a": "Tidak. Aplikasi tetap menggunakan keystore rilis dan ID paket yang sama sehingga data penjualan, menu, dan stok tetap aman."
      },
      {
        "q": "Apakah mendukung dua printer Bluetooth sekaligus?",
        "a": "Ya. Anda dapat memilih Printer Kasir dan Printer Dapur secara terpisah dengan fitur cetak otomatis tiket dapur saat transaksi selesai."
      }
    ],
    "seoTitle": "DrinkCafe — Aplikasi Kasir Minuman & Cafe Offline",
    "seoDescription": "Aplikasi kasir offline untuk kedai minuman & cafe dengan dual printer Bluetooth, multi-varian, resep & stok otomatis, dan laporan PDF/Excel."
  },
  "en": {
    "title": "DrinkCafe — Offline Beverage & Cafe POS",
    "tagline": "100% offline POS app for beverage shops and cafes with dual Bluetooth printing and recipe-based stock tracking.",
    "overview": "DrinkCafe (formerly DrinkPOS Lite) is an Android Point of Sale (POS) application built specifically for beverage kiosks, coffee shops, tea stalls, boba outlets, and SME cafes. All transactions, recipes, raw ingredient inventory, cashier shifts, and customer loyalty stamps are stored 100% locally on the device without internet dependency or monthly fees.\n\n## Key Highlights\n- **Multi-Variant Steppers**: Order multiple cup sizes at once (e.g., 3x Regular and 2x Large) in a single dialog without reopening the product.\n- **Dual Bluetooth Printer Support**: Route customer receipts to the **Cashier Printer** and price-free preparation tickets to the **Kitchen / Barista Printer** automatically.\n- **Per-Product Custom Modifiers**: Assign specific sugar levels, ice levels, and toppings per menu item.\n- **Recipe-Driven Stock & COGS**: Every cup sold automatically deducts raw ingredients and calculates exact cost of goods sold.\n- **Complete Store Operations**: Shift cash management, order hold/recall, sequential queue numbers, 10-cup loyalty stamps, selfie attendance, and PDF/XLSX/WhatsApp reports.",
    "problem": "Beverage SMEs often face slow checkout queues from repetitive variant selection, kitchen preparation errors, untracked ingredient shrinkage, and costly cloud POS subscriptions.",
    "features": [
      "100% Offline-First architecture powered by local SQLite",
      "Multi-variant quantity steppers in a single order sheet",
      "Dual ESC/POS Bluetooth printing (Cashier & Kitchen auto-print)",
      "Custom level and topping groups assigned per product",
      "Recipe-based inventory deduction, COGS, & 1-click quick restock",
      "Automatic daily queue numbers & park/recall orders",
      "Customer loyalty stamp card & shift cash reconciliation",
      "PDF, Excel XLSX, WhatsApp sharing, & offline .dpos sync packages"
    ],
    "benefits": [
      "Accelerates order entry during peak hours",
      "Sends clean preparation tickets directly to the kitchen/barista printer",
      "Zero monthly subscription fees and works reliably without internet",
      "Gives owners clear visibility into COGS, revenue, and drawer balance"
    ],
    "workflow": "1. Open Cashier Shift -> 2. Select Product & Adjust Multi-Variant Quantities -> 3. Review Order Summary & Pay (Cash/QRIS) -> 4. Cashier Receipt & Kitchen Ticket Print Automatically.",
    "architecture": "Built with Flutter and Dart using an offline-first architecture backed by local SQLite (`sqflite`), Riverpod state management, ESC/POS Bluetooth thermal printing (`print_bluetooth_thermal`), and native PDF/XLSX export.",
    "caseStudy": "### Multi-Variant Coffee Order Simulation\n| Menu Variant | Qty | Unit Price | Subtotal |\n| :--- | :--- | :--- | :--- |\n| Palm Sugar Iced Coffee (16oz) | 3 Cups | Rp 15.000 | Rp 45.000 |\n| Palm Sugar Iced Coffee (22oz) | 2 Cups | Rp 18.000 | Rp 36.000 |\n| **Order Total** | **5 Cups** | - | **Rp 81.000** |",
    "docs": "Download the latest release APK using the button above and install it on Android (in-place upgrade preserves existing local data). Configure store branding in `Pengaturan Toko & Logo` and pair your thermal printers in `Printer Bluetooth`. Developer support & donations via WhatsApp/DANA/GoPay/ShopeePay: `081775700114`.",
    "changelog": "### v1.0.8\n- Rebranded to **DrinkCafe** with new app icon, in-app logo, and **Plus Jakarta Sans** typography.\n- Redesigned grouped navigation drawer for cleaner, smoother navigation.\n- Added **Developer Info & Donation** screen (Mas Angga / Mas Ansor • `081775700114`).\n### v1.0.7\n- Implemented **Scheme A**: Multi-variant steppers in one dialog and instant order review before checkout.\n### v1.0.6\n- Added **Dual Printer** support (Cashier & Kitchen/Barista) with collision-free auto-printing.",
    "faq": [
      {
        "q": "Does DrinkCafe require an internet connection?",
        "a": "No. DrinkCafe operates 100% offline using a local SQLite database on your Android device."
      },
      {
        "q": "Will updating from DrinkPOS Lite to DrinkCafe erase my data?",
        "a": "No. It uses the same release keystore and package ID, allowing seamless in-place updates without losing existing records."
      },
      {
        "q": "Can I use separate printers for the cashier and kitchen?",
        "a": "Yes. You can assign separate Bluetooth thermal printers for Cashier receipts and Kitchen tickets with automatic printing."
      }
    ],
    "seoTitle": "DrinkCafe — Offline Beverage & Cafe POS App",
    "seoDescription": "100% offline POS app for beverage shops and cafes featuring dual Bluetooth printing, multi-variant ordering, recipe stock deduction, and PDF/Excel reports."
  }
}
```

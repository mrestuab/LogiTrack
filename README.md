# LogiTrack

LogiTrack adalah aplikasi mobile berbasis Flutter yang dirancang untuk membantu proses autentikasi pengguna dan menampilkan daftar tugas pengiriman atau aktivitas logistik. Aplikasi ini menggabungkan fitur login/registrasi dengan Firebase Authentication, dashboard tugas, detail pengiriman, serta kemampuan mengambil foto bukti pengiriman menggunakan kamera perangkat.

## Deskripsi Aplikasi

Aplikasi ini dibuat untuk memberikan pengalaman sederhana dalam mengelola tugas pengiriman, mulai dari:

- Login dan registrasi pengguna
- Validasi form email dan password
- Autentikasi berbasis Firebase
- Menampilkan daftar tugas pengiriman dari API
- Melihat detail status tugas
- Mengambil foto bukti pengiriman melalui kamera
- Logout dari sesi aktif

Aplikasi ini cocok sebagai contoh proyek Flutter yang mengintegrasikan Firebase dan API eksternal dalam satu alur aplikasi yang nyata.

## Fitur Utama

### 1. Autentikasi Pengguna
- Registrasi akun baru menggunakan email dan password
- Login akun yang sudah terdaftar
- Validasi form untuk email, password, dan konfirmasi password
- Otentikasi otomatis dengan Firebase Auth

### 2. Tampilan Login dan Registrasi
- Form login dan registrasi dengan validasi input
- Toggle visibility password
- Navigasi antar halaman login dan register

### 3. Dashboard Tugas Pengiriman
- Menampilkan daftar tugas pengiriman dalam bentuk list
- Data diambil dari API eksternal
- Status tugas ditampilkan dengan ikon yang berbeda
- Setiap item tugas dapat diklik untuk melihat detailnya

### 4. Detail Pengiriman
- Menampilkan informasi detail tugas seperti ID dan status
- Menampilkan status selesai atau belum selesai
- Fitur mengambil foto bukti pengiriman dari kamera perangkat

### 5. Logout
- Pengguna dapat logout dari aplikasi melalui ikon logout di AppBar
- Setelah logout, user akan diarahkan kembali ke halaman login

## Teknologi yang Digunakan

- Flutter
- Dart
- Firebase Authentication
- Firebase Core
- HTTP package
- Image Picker
- Material Design

## Arsitektur Aplikasi

Aplikasi ini terdiri dari beberapa komponen utama:

- `main.dart` : entry point aplikasi
- `auth_gate.dart` : gate untuk memeriksa status login pengguna
- `login_page.dart` : halaman login
- `register_page.dart` : halaman registrasi
- `dashboard_page.dart` : halaman utama berisi daftar tugas
- `delivery_detail_page.dart` : halaman detail tugas dan foto bukti
- `auth_service.dart` : service untuk login, register, logout
- `api_service.dart` : service untuk mengambil data dari API
- `delivery_task_model.dart` : model untuk tugas pengiriman
- `firebase_options.dart` : konfigurasi Firebase untuk platform yang digunakan

## Struktur Project

```bash
.
├── android/
├── ios/
├── lib/
│   ├── api_service.dart
│   ├── auth_gate.dart
│   ├── auth_service.dart
│   ├── dashboard_page.dart
│   ├── delivery_detail_page.dart
│   ├── delivery_task_model.dart
│   ├── firebase_options.dart
│   ├── login_page.dart
│   ├── main.dart
│   └── register_page.dart
├── test/
├── analysis_options.yaml
├── firebase.json
├── pubspec.yaml
├── README.md
└── ...
```

## Prasyarat

Sebelum menjalankan aplikasi, pastikan perangkat Anda sudah memiliki:

- Flutter SDK terinstall
- Dart SDK terinstall
- Emulator Android/iOS atau perangkat fisik
- Akun Firebase
- Akses ke Android Studio / VS Code / Xcode (sesuai platform yang digunakan)

## Persiapan Firebase

1. Buat project baru di [Firebase Console](https://console.firebase.google.com/)
2. Tambahkan aplikasi Android dan/atau iOS ke project Firebase
3. Aktifkan Firebase Authentication dan pilih metode Email/Password
4. Download file konfigurasi Firebase (`google-services.json` untuk Android, `GoogleService-Info.plist` untuk iOS)
5. Jalankan perintah berikut untuk menghubungkan konfigurasi Flutter dengan Firebase:

```bash
flutterfire configure
```

Jika project sudah memiliki `firebase_options.dart`, pastikan file tersebut sesuai dengan project Firebase Anda.

## Langkah Instalasi

Clone repository ini:

```bash
git clone <url-repository>
cd LogiTrack
```

Install dependency:

```bash
flutter pub get
```

## Menjalankan Aplikasi

Untuk menjalankan aplikasi di emulator atau perangkat:

```bash
flutter run
```

Jika ingin menjalankan pada perangkat tertentu:

```bash
flutter devices
flutter run -d <device-id>
```

## Alur Penggunaan Aplikasi

### Login
1. Buka aplikasi
2. Masukkan email dan password
3. Tekan tombol LOGIN
4. Jika berhasil, user akan masuk ke dashboard

### Registrasi
1. Klik tombol Daftar di sini pada halaman login
2. Masukkan email, password, dan konfirmasi password
3. Tekan tombol DAFTAR
4. Jika berhasil, user diarahkan ke dashboard

### Dashboard
- Aplikasi akan memanggil API untuk menampilkan daftar tugas pengiriman
- Klik salah satu item untuk melihat detail tugas

### Detail Tugas
- Lihat status tugas
- Ambil foto bukti pengiriman menggunakan kamera
- Foto akan ditampilkan di halaman detail

### Logout
- Klik ikon logout di kanan atas untuk keluar dari aplikasi

## API yang Digunakan

Aplikasi ini menggunakan endpoint dari JSONPlaceholder:

```text
https://jsonplaceholder.typicode.com/todos
```

Endpoint tersebut digunakan untuk simulasi data tugas pengiriman. Data JSON di-mapping ke model `DeliveryTask`.

## Catatan Penting

- Aplikasi saat ini menggunakan data dummy dari public API untuk demo tugas pengiriman.
- Fitur kamera memerlukan izin akses kamera pada perangkat yang digunakan.
- Untuk pengembangan lebih lanjut, data tugas bisa diganti dengan backend custom seperti Firebase Firestore, REST API, atau API backend milik project.

## Kemungkinan Pengembangan ke Depan

Beberapa fitur yang dapat dikembangkan lebih lanjut antara lain:

- Manajemen status pengiriman secara real-time
- Integrasi dengan database backend seperti Firestore
- Upload foto ke cloud storage
- Halaman profil pengguna
- Pencarian dan filter tugas
- Notifikasi pengiriman
- Dashboard admin dan user

## Lisensi

Project ini dibuat untuk keperluan pembelajaran dan pengembangan aplikasi Flutter. Jika Anda ingin menggunakan atau memodifikasi project ini, pastikan sesuai kebutuhan project Anda.

## Kontributor

Proyek ini dapat dikembangkan lebih lanjut sesuai kebutuhan tim atau pembelajaran. Untuk kebutuhan komersial atau tim internal, Anda dapat menyesuaikan konfigurasi Firebase, API, dan branding aplikasi.

## Penutup

LogiTrack adalah contoh aplikasi mobile yang menggabungkan autentikasi, konsumsi API, dan integrasi kamera dalam satu project Flutter. Project ini sangat cocok sebagai referensi belajar untuk pengembangan aplikasi logistik atau aplikasi task management sederhana.

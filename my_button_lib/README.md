# my_button_lib

Custom button library untuk tim.

## Fitur

- CustomButton dengan label, warna, aksi, dan border radius.
- CustomText untuk menampilkan teks dengan style opsional.

## Instalasi

Tambahkan dependency dari Git repository privat:

```yaml
dependencies:
  my_button_lib:
    git:
      url: https://github.com/perusahaan/my_button_lib.git
      ref: v0.1.0
```

Atau gunakan path lokal saat development:

```yaml
dependencies:
  my_button_lib:
    path: ../my_button_lib
```

Jalankan:

```bash
flutter pub get
```

## Penggunaan

```dart
import 'package:flutter/material.dart';
import 'package:my_button_lib/my_button_lib.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: CustomButton(
          label: 'Klik Saya',
          color: Colors.green,
          borderRadiusTanger: BorderRadius.circular(8),
          onPressed: () {
            debugPrint('Tombol ditekan!');
          },
        ),
      ),
    );
  }
}
```

## Rilis

Sebelum membuat tag versi baru:

- Update `version` di `pubspec.yaml`.
- Update `CHANGELOG.md`.
- Jalankan `flutter analyze`.
- Jalankan `flutter test`.
- Buat tag sesuai versi, contoh `v0.1.0`.

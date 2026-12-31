// Widget test untuk aplikasi profil soal2.
//
// Test lama adalah template counter dari Flutter.
// Aplikasi ini mulai dari halaman login, bukan counter.
// Test di bawah memeriksa halaman login dan validasi form login.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:soal2_profil_app/main.dart';

void main() {
  testWidgets('aplikasi mulai dari halaman login',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Login Aplikasi'), findsOneWidget);
    expect(find.text('Selamat Datang'), findsOneWidget);
    expect(find.text('NIM / Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });

  testWidgets('form kosong menampilkan pesan validasi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.ensureVisible(find.text('Masuk'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Masuk'));
    await tester.pump();

    expect(find.text('NIM atau Email wajib diisi'), findsOneWidget);
    expect(find.text('Password wajib diisi'), findsOneWidget);
    expect(find.text('Login Aplikasi'), findsOneWidget);
  });

  testWidgets('password pendek ditolak', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextFormField).at(0), '1124160129');
    await tester.enterText(find.byType(TextFormField).at(1), '12345');

    await tester.ensureVisible(find.text('Masuk'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Masuk'));
    await tester.pump();

    expect(find.text('Password minimal 6 karakter'), findsOneWidget);
    expect(find.text('Login Aplikasi'), findsOneWidget);
  });

  testWidgets('login valid membuka halaman profil',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextFormField).at(0), '1124160129');
    await tester.enterText(find.byType(TextFormField).at(1), '123456');

    await tester.ensureVisible(find.text('Masuk'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Masuk'));
    await tester.pump();

    // Login simulasi menunggu 1 detik sebelum pindah halaman.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('Profil Mahasiswa'), findsOneWidget);
    expect(find.text('Edit Profil'), findsOneWidget);
  });
}

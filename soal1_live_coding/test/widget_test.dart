// Widget test untuk halaman profil soal1.
//
// Test lama adalah template counter dari Flutter.
// Aplikasi ini tidak punya counter.
// Test di bawah memeriksa isi halaman profil yang benar-benar tampil.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:soal1_live_coding/main.dart';

void main() {
  testWidgets('halaman profil menampilkan identitas dan informasi',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Teknik Informatika'), findsOneWidget);
    expect(find.text('Informasi'), findsOneWidget);
    expect(find.byIcon(Icons.person), findsOneWidget);
    expect(find.byIcon(Icons.email), findsOneWidget);
    expect(find.byIcon(Icons.phone), findsOneWidget);
    expect(find.byIcon(Icons.school), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.byType(FloatingActionButton), findsOneWidget);
  });

  testWidgets('tombol tambah menampilkan snackbar',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byType(FloatingActionButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Nambahin apa bor ?'), findsOneWidget);

    // Tunggu snackbar hilang agar tidak ada timer yang tertinggal.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });

  testWidgets('ikon pencarian menampilkan snackbar',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.search));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Nambahin apa bro'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
  });
}

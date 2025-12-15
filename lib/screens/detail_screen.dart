// lib/screens/detail_screen.dart
// Halaman Detail - menampilkan informasi aplikasi

import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Informasi'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Image
            Container(
              height: 200,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary,
                    theme.colorScheme.secondary,
                  ],
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.flutter_dash,
                  size: 100,
                  color: Colors.white.withOpacity(0.9),
                ),
              ),
            ),

            const SizedBox(height: 24),

            Text(
              'Flutter Navigation Demo',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              'Aplikasi ini mendemonstrasikan berbagai fitur navigasi dalam Flutter menggunakan Material Design 3.',
              style: theme.textTheme.bodyLarge,
            ),

            const SizedBox(height: 24),

            _buildSection(
              context,
              'Fitur Utama',
              Icons.check_circle_outline,
              [
                'Navigasi antar halaman dengan Navigator.push()',
                'Kembali ke halaman sebelumnya dengan Navigator.pop()',
                'Mengirim data antar halaman menggunakan constructor',
                'Bottom Navigation Bar untuk navigasi tab',
                'Material Design 3 dengan color scheme modern',
              ],
            ),

            const SizedBox(height: 24),

            _buildSection(
              context,
              'Teknologi',
              Icons.code,
              [
                'Flutter Framework',
                'Material Design 3',
                'Dart Programming Language',
                'Responsive UI Design',
              ],
            ),

            const SizedBox(height: 32),

            // Button kembali menggunakan Navigator.pop()
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => Navigator.pop(context), // Kembali ke halaman sebelumnya
                icon: const Icon(Icons.arrow_back),
                label: const Text('Kembali'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
      BuildContext context,
      String title,
      IconData icon,
      List<String> items,
      ) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              title,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        ...items.map((item) => Padding(
          padding: const EdgeInsets.only(bottom: 8, left: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  item,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
            ],
          ),
        )),
      ],
    );
  }
}
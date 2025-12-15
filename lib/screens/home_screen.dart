// lib/screens/home_screen.dart
// Halaman Home - menampilkan list navigasi

import 'package:flutter/material.dart';
import '../models/user.dart';
import '../widgets/custom_card.dart';
import 'profile_screen.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Selamat Datang! 👋',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Jelajahi berbagai fitur navigasi',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 32),

              // Card untuk navigasi ke Profile dengan mengirim data
              CustomCard(
                icon: Icons.person_outline,
                title: 'Lihat Profile',
                subtitle: 'Navigasi dengan mengirim data user',
                color: Colors.blue,
                onTap: () {
                  // Membuat object user untuk dikirim
                  final user = User(
                    name: 'Muhammad Jimli Asyidi',
                    email: 'Jamal@gmail.com',
                    bio: 'Flutter Developer yang passionate dalam mobile app development',
                    avatarUrl: '',
                  );

                  // Navigator.push() - Pindah ke halaman baru dengan mengirim data
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfileScreen(user: user),
                    ),
                  );
                },
              ),

              const SizedBox(height: 16),

              // Card untuk navigasi ke Detail
              CustomCard(
                icon: Icons.info_outline,
                title: 'Detail Informasi',
                subtitle: 'Lihat informasi lebih lengkap',
                color: Colors.green,
                onTap: () {
                  // Navigator.push() - Pindah ke halaman detail
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const DetailScreen(),
                    ),
                  );
                },
              ),

              const SizedBox(height: 32),

              // Info Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primaryContainer.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: theme.colorScheme.primary.withOpacity(0.2),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.lightbulb_outline,
                          color: theme.colorScheme.primary,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Fitur Aplikasi',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildFeatureItem(context, '✓ Navigator.push() & pop()'),
                    _buildFeatureItem(context, '✓ Passing data antar halaman'),
                    _buildFeatureItem(context, '✓ BottomNavigationBar'),
                    _buildFeatureItem(context, '✓ Material Design 3'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFeatureItem(BuildContext context, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text,
        style: Theme.of(context).textTheme.bodyMedium,
      ),
    );
  }
}
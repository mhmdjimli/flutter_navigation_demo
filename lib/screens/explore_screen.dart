// lib/screens/explore_screen.dart
// Halaman Explore - tab kedua dari BottomNavigationBar

import 'package:flutter/material.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Explore',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Temukan lebih banyak konten',
                style: theme.textTheme.bodyLarge?.copyWith(
                  color: theme.colorScheme.onSurface.withOpacity(0.6),
                ),
              ),
              const SizedBox(height: 24),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  children: [
                    _buildExploreCard(
                      context,
                      Icons.code,
                      'Coding',
                      Colors.blue,
                    ),
                    _buildExploreCard(
                      context,
                      Icons.design_services,
                      'Design',
                      Colors.purple,
                    ),
                    _buildExploreCard(
                      context,
                      Icons.cloud,
                      'Cloud',
                      Colors.cyan,
                    ),
                    _buildExploreCard(
                      context,
                      Icons.security,
                      'Security',
                      Colors.red,
                    ),
                    _buildExploreCard(
                      context,
                      Icons.phonelink,
                      'Mobile',
                      Colors.green,
                    ),
                    _buildExploreCard(
                      context,
                      Icons.analytics,
                      'Analytics',
                      Colors.orange,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildExploreCard(
      BuildContext context,
      IconData icon,
      String title,
      Color color,
      ) {
    return Card(
      child: InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$title clicked!'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 40, color: color),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
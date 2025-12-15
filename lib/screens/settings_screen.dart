// lib/screens/settings_screen.dart
// Halaman Settings - tab ketiga dari BottomNavigationBar

import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
                'Settings',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 24),

              _buildSettingItem(
                context,
                Icons.notifications_outlined,
                'Notifications',
                'Manage your notifications',
              ),
              _buildSettingItem(
                context,
                Icons.privacy_tip_outlined,
                'Privacy',
                'Control your privacy settings',
              ),
              _buildSettingItem(
                context,
                Icons.language_outlined,
                'Language',
                'Choose your language',
              ),
              _buildSettingItem(
                context,
                Icons.dark_mode_outlined,
                'Theme',
                'Light or dark mode',
              ),
              _buildSettingItem(
                context,
                Icons.info_outlined,
                'About',
                'App version and info',
              ),
              _buildSettingItem(
                context,
                Icons.help_outline,
                'Help & Support',
                'Get help and contact us',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSettingItem(
      BuildContext context,
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('$title tapped!'),
              behavior: SnackBarBehavior.floating,
            ),
          );
        },
      ),
    );
  }
}
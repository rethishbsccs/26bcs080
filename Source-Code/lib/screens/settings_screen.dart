import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Settings screen for AutoGarage Manager.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({
    super.key,
    this.onLogout,
  });

  final VoidCallback? onLogout;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _serviceReminders = true;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: SafeArea(
        child: ListView(
          padding: AppSpacing.screenPadding,
          children: [
            Text('Preferences', style: textTheme.titleSmall),
            const SizedBox(height: AppSpacing.sm),
            Card(
              child: Column(
                children: [
                  SwitchListTile(
                    title: const Text('Push Notifications'),
                    subtitle: const Text('Alerts for bookings and updates'),
                    secondary: const Icon(Icons.notifications_outlined),
                    value: _notificationsEnabled,
                    onChanged: (value) {
                      setState(() => _notificationsEnabled = value);
                    },
                  ),
                  const Divider(),
                  SwitchListTile(
                    title: const Text('Service Reminders'),
                    subtitle: const Text('Get notified before due maintenance'),
                    secondary: const Icon(Icons.build_outlined),
                    value: _serviceReminders,
                    onChanged: (value) {
                      setState(() => _serviceReminders = value);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xl),
            Text('Account', style: textTheme.titleSmall),
            const SizedBox(height: AppSpacing.sm),
            Card(
              child: ListTile(
                leading: const Icon(Icons.logout, color: AppColors.accent),
                title: const Text(
                  'Logout',
                  style: TextStyle(color: AppColors.accent),
                ),
                subtitle: const Text('Return to the welcome screen'),
                onTap: widget.onLogout,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

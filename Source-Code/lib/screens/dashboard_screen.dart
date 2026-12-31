import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// AutoGarage Manager dashboard displaying key operational metrics:
/// total vehicles, today's bookings, completed services, and pending services.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
    required this.onCalculate,
    this.totalVehicles = 48,
    this.todaysBookings = 12,
    this.completedServices = 136,
    this.pendingServices = 7,
  });

  final VoidCallback onCalculate;
  final int totalVehicles;
  final int todaysBookings;
  final int completedServices;
  final int pendingServices;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final textTheme = theme.textTheme;

    return SafeArea(
      child: ListView(
        padding: AppSpacing.screenPadding,
        children: [
          Text('AutoGarage Manager', style: textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'Workshop overview & daily status',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xl),

          // Highlight banner
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: const BorderRadius.all(Radius.circular(AppRadii.xl)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'TODAY AT A GLANCE',
                  style: textTheme.labelSmall?.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.8),
                    letterSpacing: 1.0,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '$todaysBookings bookings scheduled today',
                  style: textTheme.headlineSmall?.copyWith(
                    color: colors.onPrimary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '$pendingServices services currently awaiting completion.',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onPrimary.withValues(alpha: 0.85),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                FilledButton.icon(
                  onPressed: onCalculate,
                  style: FilledButton.styleFrom(
                    backgroundColor: colors.onPrimary,
                    foregroundColor: colors.primary,
                  ),
                  icon: const Icon(Icons.settings_outlined),
                  label: const Text('Manage settings'),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          Text('Key Metrics', style: textTheme.titleMedium),
          const SizedBox(height: AppSpacing.md),

          // 2x2 metrics grid
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: AppSpacing.md,
            mainAxisSpacing: AppSpacing.md,
            childAspectRatio: 1.25,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [
              _MetricCard(
                label: 'Total Vehicles',
                value: '$totalVehicles',
                icon: Icons.directions_car_rounded,
                accentColor: colors.primary,
              ),
              _MetricCard(
                label: "Today's Bookings",
                value: '$todaysBookings',
                icon: Icons.calendar_today_rounded,
                accentColor: AppColors.warning,
              ),
              _MetricCard(
                label: 'Completed Services',
                value: '$completedServices',
                icon: Icons.check_circle_rounded,
                accentColor: AppColors.success,
              ),
              _MetricCard(
                label: 'Pending Services',
                value: '$pendingServices',
                icon: Icons.pending_actions_rounded,
                accentColor: AppColors.accent,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MetricCard extends StatelessWidget {
  const _MetricCard({
    required this.label,
    required this.value,
    required this.icon,
    required this.accentColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color accentColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Card(
      child: Padding(
        padding: AppSpacing.cardPadding,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.12),
                borderRadius: const BorderRadius.all(Radius.circular(AppRadii.sm)),
              ),
              child: Icon(icon, color: accentColor, size: 22),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: textTheme.headlineMedium),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

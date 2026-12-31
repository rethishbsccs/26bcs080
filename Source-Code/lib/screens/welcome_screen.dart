import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

/// Welcome screen for AutoGarage Manager with logo, tagline,
/// and Login / Register actions.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    this.onLogin,
    this.onRegister,
  });

  final VoidCallback? onLogin;
  final VoidCallback? onRegister;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.xl,
            vertical: AppSpacing.lg,
          ),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // AutoGarage Manager logo badge
              Container(
                width: 104,
                height: 104,
                decoration: BoxDecoration(
                  color: colorScheme.primary.withValues(alpha: 0.12),
                  borderRadius: const BorderRadius.all(Radius.circular(28)),
                  border: Border.all(
                    color: colorScheme.primary.withValues(alpha: 0.35),
                    width: 1.5,
                  ),
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.garage_rounded,
                      size: 56,
                      color: colorScheme.primary,
                    ),
                    Positioned(
                      right: 16,
                      bottom: 16,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.accent,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: colorScheme.surface,
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.build_rounded,
                          size: 12,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // App title
              Text(
                'AutoGarage Manager',
                textAlign: TextAlign.center,
                style: textTheme.displaySmall,
              ),
              const SizedBox(height: AppSpacing.sm),

              // Tagline
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 320),
                child: Text(
                  'Smart vehicle maintenance, service tracking, and garage control in one place.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyLarge?.copyWith(
                    color: textTheme.bodyMedium?.color,
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),

              // Compact feature card
              Card(
                child: Padding(
                  padding: AppSpacing.cardPadding,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _HighlightItem(
                        icon: Icons.directions_car_rounded,
                        label: 'Vehicles',
                        color: colorScheme.primary,
                      ),
                      _HighlightItem(
                        icon: Icons.handyman_rounded,
                        label: 'Service',
                        color: AppColors.warning,
                      ),
                      _HighlightItem(
                        icon: Icons.analytics_rounded,
                        label: 'Insights',
                        color: AppColors.success,
                      ),
                    ],
                  ),
                ),
              ),

              const Spacer(flex: 3),

              // Login button
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: onLogin ?? () {},
                  child: const Text('Login'),
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              // Register button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: onRegister ?? () {},
                  child: const Text('Register'),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ),
        ),
      ),
    );
  }
}

class _HighlightItem extends StatelessWidget {
  const _HighlightItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 22),
        const SizedBox(height: AppSpacing.xs),
        Text(label, style: textTheme.labelMedium),
      ],
    );
  }
}

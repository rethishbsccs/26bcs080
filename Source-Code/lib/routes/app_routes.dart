import 'package:material_ui/material_ui.dart';

import '../screens/dashboard_screen.dart';
import '../screens/login_screen.dart';
import '../screens/register_screen.dart';
import '../screens/settings_screen.dart';
import '../screens/welcome_screen.dart';

/// Centralized named routes for Home, Login, Register, Dashboard, and Settings.
abstract final class AppRoutes {
  static const String home = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String dashboard = '/dashboard';
  static const String settings = '/settings';

  static Map<String, WidgetBuilder> buildRoutes() {
    return {
      home: (context) => WelcomeScreen(
            onLogin: () => Navigator.pushNamed(context, login),
            onRegister: () => Navigator.pushNamed(context, register),
          ),
      login: (context) => LoginScreen(
            onLogin: (_, __) => Navigator.pushNamedAndRemoveUntil(
              context,
              dashboard,
              (route) => false,
            ),
            onRegister: () => Navigator.pushReplacementNamed(context, register),
          ),
      register: (context) => RegisterScreen(
            onRegister: (_, __, ___, ____) => Navigator.pushNamedAndRemoveUntil(
              context,
              dashboard,
              (route) => false,
            ),
            onLogin: () => Navigator.pushReplacementNamed(context, login),
          ),
      dashboard: (context) => _DashboardShell(
            onOpenSettings: () => Navigator.pushNamed(context, settings),
            onOpenHome: () => Navigator.pushNamedAndRemoveUntil(
              context,
              home,
              (route) => false,
            ),
          ),
      settings: (context) => SettingsScreen(
            onLogout: () => Navigator.pushNamedAndRemoveUntil(
              context,
              home,
              (route) => false,
            ),
          ),
    };
  }
}

class _DashboardShell extends StatelessWidget {
  const _DashboardShell({
    required this.onOpenSettings,
    required this.onOpenHome,
  });

  final VoidCallback onOpenSettings;
  final VoidCallback onOpenHome;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            icon: const Icon(Icons.settings_outlined),
            onPressed: onOpenSettings,
          ),
          IconButton(
            tooltip: 'Home',
            icon: const Icon(Icons.home_outlined),
            onPressed: onOpenHome,
          ),
        ],
      ),
      body: DashboardScreen(
        onCalculate: onOpenSettings,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: 0,
        onDestinationSelected: (index) {
          if (index == 1) onOpenSettings();
          if (index == 2) onOpenHome();
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            selectedIcon: Icon(Icons.settings),
            label: 'Settings',
          ),
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
        ],
      ),
    );
  }
}

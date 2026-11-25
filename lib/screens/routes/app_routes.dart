import 'package:get/get.dart';

import '../admins/admin_dashboard.dart';
import '../authentication/login.dart';
import '../authentication/register.dart';
import '../customer/new.dart';
import 'auth_middleware.dart';
import 'splash_screen.dart';

class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String register = '/register';
  static const String adminDashboard = '/admin-dashboard';
  static const String userHome = '/user-home';

  static List<GetPage> pages = [
    GetPage(name: splash, page: () => const SplashScreen()),
    GetPage(name: login, page: () => const LoginScreen()),
    GetPage(name: register, page: () => const RegisterScreen()),
    // Sirf admin (admin@gmail.com)
    GetPage(
      name: adminDashboard,
      page: () => const AdminDashboard(),
      middlewares: [AdminMiddleware()],
    ),
    // Customer / user (user@gmail.com) - koi bhi logged-in user
    GetPage(
      name: userHome,
      page: () => const CustomerDashboard(),
      middlewares: [AuthMiddleware()],
    ),
  ];
}

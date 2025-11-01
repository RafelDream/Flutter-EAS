import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'providers/user_provider.dart';
import 'pages/home_page.dart';
import 'pages/profil_page.dart';
import 'pages/login_page.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => UserProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      initialLocation: '/login',
      routes: [
        GoRoute(
          path: '/login',
          name: 'login',
          pageBuilder: (context, state) =>
              _buildPageWithTransition(const LoginPage()),
        ),
        GoRoute(
          path: '/home',
          name: 'home',
          pageBuilder: (context, state) {
            final user = context.read<UserProvider>();
            return _buildPageWithTransition(
              HomePage(
                username: user.username,
                email: user.email,
                hobby: user.hobby,
              ),
            );
          },
        ),
        GoRoute(
          path: '/profile/:username',
          name: 'profile',
          pageBuilder: (context, state) {
            final username = state.pathParameters['username']!;
            final user = context.read<UserProvider>();
            return _buildPageWithTransition(
              ProfilePage(
                username: username,
                email: user.email,
                hobby: user.hobby,
              ),
            );
          },
        ),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Profile App',
      routerConfig: router,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        textTheme: GoogleFonts.latoTextTheme(),
        useMaterial3: true,
      ),
    );
  }

  /// 🔹 Fungsi helper untuk menambahkan animasi transisi halus antar halaman
  static CustomTransitionPage _buildPageWithTransition(Widget child) {
    return CustomTransitionPage(
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: child,
        );
      },
    );
  }
}

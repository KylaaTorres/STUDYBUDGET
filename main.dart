import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'splash_screen.dart';
import 'login.dart';
import 'signup.dart';
import 'forgotpass.dart';
import 'home.dart';
import 'wallet.dart';
import 'create_category.dart';
import 'expense_category.dart';
import 'notifications.dart';
import 'more.dart';
import 'profile.dart';
import 'notes.dart';
import 'calendar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Study Budget',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
        colorScheme: const ColorScheme.dark(
          surface: Colors.black,
          primary: Colors.white,
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/forgot-password': (context) => const ForgotPasswordScreen(),
        '/home': (context) => const HomeScreen(),
        '/wallet': (context) => const WalletScreen(),
        '/create-category': (context) => const CreateCategoryScreen(),
        '/expense-categories': (context) => const ExpenseCategoriesScreen(),
        '/calendar': (context) => const CalendarScreen(),
        '/notifications': (context) => const NotificationsScreen(),
        '/more': (context) => const MoreScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/notes': (context) => const NotesScreen(),
      },
    );
  }
}

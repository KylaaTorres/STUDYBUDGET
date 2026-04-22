import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'calendar.dart';
import 'create_category.dart';
import 'expense_category.dart';
import 'home.dart';
import 'notes.dart';
import 'profile.dart';
import 'wallet.dart';

class MoreScreen extends StatelessWidget {
  final int previousIndex;

  const MoreScreen({super.key, this.previousIndex = 0});

  void _goToScreen(BuildContext context, int index) {
    if (index == 4) return;

    Widget screen;
    if (index == 0) {
      screen = const HomeScreen();
    } else if (index == 1) {
      screen = const CreateCategoryScreen();
    } else if (index == 2) {
      screen = const ExpenseCategoriesScreen();
    } else {
      screen = const CalendarScreen();
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  Widget buildBottomNav(BuildContext context) {
    Widget navItem({
      required IconData icon,
      required String label,
      required int index,
    }) {
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () => _goToScreen(context, index),
          child: SizedBox(
            height: 80,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: Colors.white, size: 26),
                const SizedBox(height: 4),
                Text(
                  label,
                  style: GoogleFonts.poppins(color: Colors.white, fontSize: 11),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Material(
      color: const Color(0xFF4A4A4A),
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(25),
        topRight: Radius.circular(25),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 80,
          child: Row(
            children: [
              navItem(icon: Icons.home_outlined, label: 'Home', index: 0),
              navItem(
                icon: Icons.add_box_outlined,
                label: 'Allowance',
                index: 1,
              ),
              navItem(
                icon: Icons.grid_view_rounded,
                label: 'Expenses',
                index: 2,
              ),
              navItem(
                icon: Icons.calendar_month_outlined,
                label: 'Calendar',
                index: 3,
              ),
              navItem(icon: Icons.more_horiz, label: 'More', index: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget menuItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30),
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Icon(icon, color: Colors.black, size: 34),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: Colors.black, size: 36),
          ],
        ),
      ),
    );
  }

  Widget _homeBackground() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            'assets/images/owl_logo.png',
            height: 110,
            errorBuilder: (context, error, stackTrace) {
              return const SizedBox(
                height: 110,
                child: Icon(
                  Icons.image_outlined,
                  color: Colors.white54,
                  size: 40,
                ),
              );
            },
          ),
          const SizedBox(height: 20),
          Container(
            width: 170,
            height: 98,
            decoration: BoxDecoration(
              color: const Color(0xFF333333),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            width: 170,
            height: 98,
            decoration: BoxDecoration(
              color: const Color(0xFF333333),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          const SizedBox(height: 30),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _allowanceBackground() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
      child: Column(
        children: [
          const SizedBox(height: 86),
          Container(
            width: double.infinity,
            height: 130,
            decoration: BoxDecoration(
              color: const Color(0xFF666666),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            height: 130,
            decoration: BoxDecoration(
              color: const Color(0xFF666666),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            height: 130,
            decoration: BoxDecoration(
              color: const Color(0xFF666666),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
        ],
      ),
    );
  }

  Widget _expensesBackground() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 16, 12, 10),
      child: Column(
        children: [
          const SizedBox(height: 82),
          Container(
            width: double.infinity,
            height: 58,
            decoration: BoxDecoration(
              color: const Color(0xFF5D5D5D),
              borderRadius: BorderRadius.circular(18),
            ),
          ),
          const SizedBox(height: 18),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF333333),
                borderRadius: BorderRadius.circular(18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _calendarBackground() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 10),
      child: Column(
        children: [
          const SizedBox(height: 90),
          Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: const Color(0xFF3384BF),
              borderRadius: BorderRadius.circular(22),
            ),
          ),
          const SizedBox(height: 2),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFD8D8D8),
                borderRadius: BorderRadius.circular(34),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildBackground() {
    if (previousIndex == 1) {
      return _allowanceBackground();
    } else if (previousIndex == 2) {
      return _expensesBackground();
    } else if (previousIndex == 3) {
      return _calendarBackground();
    } else {
      return _homeBackground();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double panelWidth = MediaQuery.of(context).size.width * 0.78;

    return Scaffold(
      backgroundColor: Colors.black,
      bottomNavigationBar: buildBottomNav(context),
      body: SafeArea(
        child: Stack(
          children: [
            Positioned.fill(child: buildBackground()),
            Align(
              alignment: Alignment.centerRight,
              child: IgnorePointer(
                ignoring: false,
                child: SizedBox(
                  width: panelWidth,
                  child: Column(
                    children: [
                      Container(
                        height: 140,
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: Color(0xFF666666),
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(34),
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          color: const Color(0xFFE8E8E8),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(18, 34, 18, 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                menuItem(
                                  icon: Icons.wallet_outlined,
                                  title: 'Wallet',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const WalletScreen(),
                                      ),
                                    );
                                  },
                                ),
                                menuItem(
                                  icon: Icons.edit_calendar_outlined,
                                  title: 'Notes',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const NotesScreen(),
                                      ),
                                    );
                                  },
                                ),
                                menuItem(
                                  icon: Icons.person,
                                  title: 'Profile',
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => const ProfileScreen(),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

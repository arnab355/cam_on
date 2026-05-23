import 'package:flutter/material.dart';
import 'dashboard_screen.dart';

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const Center(
      child: Text(
        'Add New Camera Screen (Admin Only)',
        style: TextStyle(color: Color(0xFF1E1B4B), fontSize: 18),
      ),
    ),
    const Center(
      child: Text(
        'User Profile Screen',
        style: TextStyle(color: Color(0xFF1E1B4B), fontSize: 18),
      ),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_currentIndex],
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF4F46E5).withOpacity(0.1),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          backgroundColor: Colors.white,
          indicatorColor: const Color(0xFFE0E7FF),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_rounded, color: Color(0xFF4F46E5)),
              label: 'Hub',
            ),
            NavigationDestination(
              icon: Icon(Icons.add_a_photo_rounded, color: Color(0xFFD946EF)),
              label: 'Add Asset',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_pin_rounded, color: Color(0xFF6366F1)),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}

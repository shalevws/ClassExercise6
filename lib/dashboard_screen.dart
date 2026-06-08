import 'package:flutter/material.dart';
import 'settings_screen.dart'; 
import 'profile_screen.dart'; 
import 'resume_screen.dart';   

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;
  late final List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = [
      const ServiceGridMenu(), 
      const SettingsScreen(), 
      const ProfileWrapper(), 
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _tabs[_currentIndex]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}


class ProfileWrapper extends StatelessWidget {
  const ProfileWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Navigator(
      onGenerateRoute: (settings) {
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: const ProfileScreen(),
            floatingActionButton: FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ResumeScreen()),
                );
              },
              backgroundColor: Colors.pinkAccent,
              label: const Text('View Resume', style: TextStyle(color: Colors.white)),
              icon: const Icon(Icons.description, color: Colors.white),
            ),
          ),
        );
      },
    );
  }
}

class ServiceGridMenu extends StatefulWidget {
  const ServiceGridMenu({Key? key}) : super(key: key);

  @override
  State<ServiceGridMenu> createState() => _ServiceGridMenuState();
}

class _ServiceGridMenuState extends State<ServiceGridMenu> {
  bool _showSecondMenu = false;

  final List<Map<String, dynamic>> _menu1 = [
    {'name': 'Cleaning', 'assetPath': 'assets/cleaning.png', 'color': Colors.blue.shade50, 'borderColor': Colors.blue},
    {'name': 'Plumber', 'assetPath': 'assets/plumber.png', 'color': Colors.grey.shade100, 'borderColor': Colors.transparent},
    {'name': 'Electrician', 'assetPath': 'assets/electrician.png', 'color': Colors.grey.shade100, 'borderColor': Colors.transparent},
    {'name': 'Painter', 'assetPath': 'assets/painter.png', 'color': Colors.grey.shade100, 'borderColor': Colors.transparent},
    {'name': 'Carpenter', 'assetPath': 'assets/carpenter.png', 'color': Colors.grey.shade100, 'borderColor': Colors.transparent},
    {'name': 'Gardener', 'assetPath': 'assets/gardener.png', 'color': Colors.grey.shade100, 'borderColor': Colors.transparent},
  ];

  final List<Map<String, dynamic>> _menu2 = [
    {
      'name': 'AC Repair', 
      'assetPath': 'assets/air-conditioner.png', 
      'color': Colors.grey.shade100, 
      'borderColor': Colors.transparent
    },
    {
      'name': 'Locksmith', 
      'assetPath': 'assets/locksmith.png', 
      'color': Colors.grey.shade100, 
      'borderColor': Colors.transparent
    },
  ];

  @override
  Widget build(BuildContext context) {
    final currentMenu = _showSecondMenu ? _menu2 : _menu1;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Stack(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              if (_showSecondMenu)
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Colors.black),
                  onPressed: () {
                    setState(() {
                      _showSecondMenu = false;
                    });
                  },
                ),
              const SizedBox(height: 10),
              const Text(
                'Which service\ndo you need?',
                style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, height: 1.2),
              ),
              const SizedBox(height: 30),
              Expanded(
                child: GridView.builder(
                  itemCount: currentMenu.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.0,
                  ),
                  itemBuilder: (context, index) {
                    final item = currentMenu[index];
                    return Container(
                      decoration: BoxDecoration(
                        color: item['color'],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: item['borderColor'], width: 2),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            item['assetPath'] ?? 'assets/cleaning.png', 
                            height: 60,
                            width: 60,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(Icons.construction, size: 40, color: Colors.grey);
                            },
                          ),
                          const SizedBox(height: 12),
                          Text(
                            item['name'],
                            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.black87),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
          if (!_showSecondMenu)
            Positioned(
              right: 0,
              bottom: 20,
              child: FloatingActionButton(
                mini: true,
                backgroundColor: Colors.blue,
                elevation: 4,
                onPressed: () {
                  setState(() {
                    _showSecondMenu = true;
                  });
                },
                child: const Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
              ),
            ),
        ],
      ),
    );
  }
}
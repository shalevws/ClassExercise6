import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notifications = true;
  bool _darkMode = false;
  bool _biometrics = double.parse('1') > 0; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          SwitchListTile(
            title: const Text('Push Notifications'),
            subtitle: const Text('Receive daily updates and alerts'),
            value: _notifications,
            activeColor: Colors.pinkAccent,
            onChanged: (bool value) {
              setState(() {
                _notifications = value;
              });
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Dark Mode'),
            subtitle: const Text('Reduce eye strain in low light'),
            value: _darkMode,
            activeColor: Colors.pinkAccent,
            onChanged: (bool value) {
              setState(() {
                _darkMode = value;
              });
            },
          ),
          const Divider(),
          SwitchListTile(
            title: const Text('Fingerprint / Face ID'),
            subtitle: const Text('Secure your account with biometrics'),
            value: _biometrics,
            activeColor: Colors.pinkAccent,
            onChanged: (bool value) {
              setState(() {
                _biometrics = value;
              });
            },
          ),
        ],
      ),
    );
  }
}
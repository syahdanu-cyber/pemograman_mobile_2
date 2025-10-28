import 'package:flutter/material.dart';
import 'screens/profile_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatefulWidget {
  const ProfileCardApp({Key? key}) : super(key: key);

  @override
  State<ProfileCardApp> createState() => _ProfileCardAppState();
}

class _ProfileCardAppState extends State<ProfileCardApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card App',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Profile Card App'),
          actions: [
            PopupMenuButton<String>(
              onSelected: (value) {
                setState(() {
                  if (value == 'light') {
                    _themeMode = ThemeMode.light;
                  } else if (value == 'dark') {
                    _themeMode = ThemeMode.dark;
                  } else {
                    _themeMode = ThemeMode.system;
                  }
                });
              },
              itemBuilder: (context) => [
                const PopupMenuItem(value: 'light', child: Text('Tema Terang')),
                const PopupMenuItem(value: 'dark', child: Text('Tema Gelap')),
                const PopupMenuItem(value: 'system', child: Text('Ikuti Sistem')),
              ],
              icon: const Icon(Icons.color_lens),
            ),
          ],
        ),
        body: const ProfilePage(),
      ),
    );
  }
}

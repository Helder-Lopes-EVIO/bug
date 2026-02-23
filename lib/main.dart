import 'package:bug/nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:hyper_snackbar/hyper_snackbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      navigatorKey: HyperSnackbar.navigatorKey,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIcon = 0;
  void _showSnackBar() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Hello from SnackBar!'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Material(
            child: SideNavBar(
              items: [
                SideNavItem(
                    title: 'Home',
                    icon: Icons.home,
                    submenus: ['Submenu 1', 'Submenu 2']),
                SideNavItem(
                    title: 'Profile',
                    icon: Icons.person,
                    submenus: ['Submenu A', 'Submenu B']),
                SideNavItem(
                    title: 'Settings',
                    icon: Icons.settings,
                    submenus: ['Submenu X', 'Submenu Y']),
              ],
              onItemSelected: (index) {
                setState(() {
                  selectedIcon = index;
                });
              },
              selectedIndex: selectedIcon,
            ),
          ),
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => _showSnackBar(),
                    child: const Text('Show SnackBar'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

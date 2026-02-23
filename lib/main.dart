import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class SideNavBar extends StatefulWidget {
  final List<SideNavItem> items;
  final ValueChanged<int> onItemSelected;
  final int selectedIndex;

  const SideNavBar({
    super.key,
    required this.items,
    required this.onItemSelected,
    required this.selectedIndex,
  });

  @override
  State<SideNavBar> createState() => _SideNavBarState();
}

class _SideNavBarState extends State<SideNavBar> {
  OverlayEntry? _submenuOverlay;
  int? _hoveredIndex;

  void _showSubmenu(BuildContext context, int index) {
    final submenuItems = widget.items[index].submenus;
    if (submenuItems.isEmpty) return;

    _submenuOverlay = OverlayEntry(
      builder: (context) {
        return Row(
          children: [
            SizedBox(
              width: 220,
            ),
            Material(
              color: Colors.transparent,
              child: Container(
                width: 244,
                height: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.amber[20],
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(8),
                    bottomRight: Radius.circular(8),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withAlpha(25),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Material(
                  elevation: 4,
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 200),
                    color: Colors.grey,
                    child: ListView(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      children: [
                        for (final submenu in submenuItems)
                          ListTile(
                            title: Text(submenu),
                            onTap: () {
                              widget.onItemSelected(index);
                              _removeSubmenu();
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            MouseRegion(
              onEnter: (_) => _removeSubmenu(),
              child: SizedBox(
                width: MediaQuery.of(context).size.width - (220 + 244),
                height: double.infinity,
              ),
            )
          ],
        );
      },
    );
    Overlay.of(context).insert(_submenuOverlay!);
  }

  void _removeSubmenu() {
    _submenuOverlay?.remove();
    _submenuOverlay = null;
    setState(() {
      _hoveredIndex = null;
    });
  }

  @override
  void dispose() {
    _removeSubmenu();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      child: Container(
        width: 220,
        height: double.infinity,
        color: Colors.grey[200],
        child: ListView.builder(
          itemCount: widget.items.length,
          itemBuilder: (context, i) {
            return ListTile(
              selected: widget.selectedIndex == i,
              leading: Icon(widget.items[i].icon),
              title: Text(widget.items[i].title),
              onTap: () {
                setState(() {
                  _hoveredIndex = i;
                });
                _showSubmenu(context, i);
              },
            );
          },
        ),
      ),
    );
  }
}

class SideNavItem {
  final String title;
  final IconData icon;
  final List<String> submenus;

  SideNavItem({
    required this.title,
    required this.icon,
    required this.submenus,
  });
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
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Row(
        children: [
          SideNavBar(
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
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _showSnackBar,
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

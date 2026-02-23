import 'package:flutter/material.dart';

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

  void _showSubmenu(BuildContext context, int index) {
    _removeSubmenu();
    final submenuItems = widget.items[index].submenus;
    if (submenuItems.isEmpty) return;

    _submenuOverlay = OverlayEntry(
      canSizeOverlay: true,
      maintainState: true,
      opaque: false,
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
              hitTestBehavior: HitTestBehavior.translucent,
              child: SizedBox(
                width: MediaQuery.of(context).size.width - (220 + 244),
                height: double.infinity,
              ),
            )
          ],
        );
      },
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Overlay.of(context).insert(
        _submenuOverlay!,
      );
    });
  }

  void _removeSubmenu() {
    _submenuOverlay?.remove();
    _submenuOverlay = null;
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

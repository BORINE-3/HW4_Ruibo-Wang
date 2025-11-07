import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

class ShellScaffold extends StatelessWidget {
  final Widget child;

  const ShellScaffold({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {

    final state = GoRouterState.of(context);
    final loc = state.uri.path;

    final inDetail = loc.contains('/detail/');

    String appBarTitle = 'Books';
    if (loc.contains('/profile')) {
      appBarTitle = 'Profile';
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xFFFEF7FF), 
        statusBarIconBrightness: Brightness.dark, 
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFFFFFF),
        appBar: inDetail
            ? null
            : AppBar(
                backgroundColor: const Color(0xFFFEF7FF), 
                foregroundColor: Colors.black,
                elevation: 0,
                leading: Builder(
                  builder: (context) => IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () {
                      Scaffold.of(context).openDrawer();
                    },
                  ),
                ),
                title: Text(appBarTitle),
                centerTitle: true,
                actions: [
                  IconButton(
                    icon: const Icon(Icons.account_circle_outlined),
                    onPressed: () {},
                  ),
                ],
              ),
        drawer: inDetail ? null : _buildDrawer(context),
        body: child,
        bottomNavigationBar: inDetail ? null : _buildNavBar(context, loc),
      ),
    );
  }

  Widget _buildDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Color(0xFFFEF7FF), 
            ),
            child: const Text(
              'Menu',
              style: TextStyle(
                color: Colors.black, 
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('By Author'),
            onTap: () {
              Navigator.pop(context);
              context.go('/byAuthor');
            },
          ),
          ListTile(
            leading: const Icon(Icons.title),
            title: const Text('By Title'),
            onTap: () {
              Navigator.pop(context);
              context.go('/byTitle');
            },
          ),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              context.go('/profile');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNavBar(BuildContext context, String currentLocation) {
    int currentIndex = 0;
    
    if (currentLocation.contains('/byAuthor')) {
      currentIndex = 0;
    } else if (currentLocation.contains('/byTitle')) {
      currentIndex = 1;
    } else if (currentLocation.contains('/profile')) {
      currentIndex = 2;
    }

    return NavigationBar(
      selectedIndex: currentIndex,
      onDestinationSelected: (index) {
        switch (index) {
          case 0:
            context.go('/byAuthor');
            break;
          case 1:
            context.go('/byTitle');
            break;
          case 2:
            context.go('/profile');
            break;
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'By Author',
        ),
        NavigationDestination(
          icon: Icon(Icons.title_outlined),
          selectedIcon: Icon(Icons.title),
          label: 'By Title',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings),
          label: 'Profile',
        ),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'package:sidebarx/sidebarx.dart';
import 'pages/home_page.dart';
import 'pages/simple_page.dart';

void main() {
  runApp(const MyApp());
}

/* =========================
   APP ROOT
========================= */
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SidebarX Styled App',
      theme: ThemeData(
        primaryColor: primaryColor,
        canvasColor: canvasColor,
        scaffoldBackgroundColor: scaffoldBackgroundColor,
        textTheme: const TextTheme(
          headlineSmall: TextStyle(
            color: Colors.white,
            fontSize: 42,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      home: const MainLayout(),
    );
  }
}

/* =========================
   PAGE MODEL
========================= */
class AppPage {
  final String title;
  final IconData icon;
  final Widget screen;

  const AppPage({
    required this.title,
    required this.icon,
    required this.screen,
  });
}

/* =========================
   MAIN LAYOUT
========================= */
class MainLayout extends StatefulWidget {
  const MainLayout({super.key});

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  final _controller = SidebarXController(selectedIndex: 0, extended: true);
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  /// 🔥 AJOUTER DES PAGES ICI
  final List<AppPage> pages = const [
    AppPage(
      title: 'Acceuil',
      icon: Icons.home,
      screen: HomePage(),
    ),
    AppPage(
      title: 'Stock',
      icon: Icons.search,
      screen: SimplePage(title: 'Stock'),
    ),
    AppPage(
      title: 'Transport',
      icon: Icons.people,
      screen: SimplePage(title: 'Transport'),
    ),
    AppPage(
      title: 'Météo',
      icon: Icons.settings,
      screen: SimplePage(title: 'Méteo'),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = MediaQuery.of(context).size.width < 600;

    return Scaffold(
      key: _scaffoldKey,
      appBar: isSmallScreen
          ? AppBar(
              backgroundColor: canvasColor,
              title: Text(pages[_controller.selectedIndex].title),
              leading: IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
            )
          : null,
      drawer: AppSidebar(
        controller: _controller,
        pages: pages,
      ),
      body: Row(
        children: [
          if (!isSmallScreen)
            AppSidebar(
              controller: _controller,
              pages: pages,
            ),
          Expanded(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (_, __) {
                return pages[_controller.selectedIndex].screen;
              },
            ),
          ),
        ],
      ),
    );
  }
}

/* =========================
   SIDEBAR
========================= */
class AppSidebar extends StatelessWidget {
  const AppSidebar({
    super.key,
    required this.controller,
    required this.pages,
  });

  final SidebarXController controller;
  final List<AppPage> pages;

  @override
  Widget build(BuildContext context) {
    return SidebarX(
      controller: controller,
      theme: SidebarXTheme(
        margin: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: canvasColor,
          borderRadius: BorderRadius.circular(20),
        ),
        hoverColor: scaffoldBackgroundColor,
        textStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
        selectedTextStyle: const TextStyle(color: Colors.white),
        itemTextPadding: const EdgeInsets.only(left: 30),
        selectedItemTextPadding: const EdgeInsets.only(left: 30),
        itemDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: canvasColor),
        ),
        selectedItemDecoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          gradient: const LinearGradient(
            colors: [accentCanvasColor, canvasColor],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.28),
              blurRadius: 30,
            )
          ],
        ),
        iconTheme: IconThemeData(
          color: Colors.white.withOpacity(0.7),
          size: 20,
        ),
        selectedIconTheme: const IconThemeData(
          color: Colors.white,
          size: 20,
        ),
      ),
      extendedTheme: const SidebarXTheme(
        width: 220,
        decoration: BoxDecoration(color: canvasColor),
      ),
      headerBuilder: (_, __) => const SizedBox(
        height: 100,
        child: Padding(
          padding: EdgeInsets.all(16),
          child: FlutterLogo(),
        ),
      ),
      footerDivider: divider,
      items: pages
          .map(
            (page) => SidebarXItem(
              icon: page.icon,
              label: page.title,
            ),
          )
          .toList(),
    );
  }
}


/* =========================
   COLORS
========================= */
const primaryColor = Color(0xFF685BFF);
const canvasColor = Color(0xFF2E2E48);
const scaffoldBackgroundColor = Color(0xFF464667);
const accentCanvasColor = Color(0xFF3E3E61);
const white = Colors.white;
final divider = Divider(color: white.withOpacity(0.3), height: 1);

import 'package:flutter/material.dart';

class DashboardCardData {
  final String title;
  final String description;
  final IconData icon;
  final Color color;

  const DashboardCardData({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
  });
}

class HomeViewModel extends ChangeNotifier {
  final List<String> _drawerItems = const [
    'Overview',
    'Projects',
    'Insights',
    'Settings',
  ];

  final List<DashboardCardData> _cards = const [
    DashboardCardData(
      title: 'Project Pulse',
      description: 'Track deadlines and sprint progress at a glance.',
      icon: Icons.timeline,
      color: Colors.indigo,
    ),
    DashboardCardData(
      title: 'Team Capacity',
      description: 'See resource load and availability for every member.',
      icon: Icons.people_alt,
      color: Colors.teal,
    ),
    DashboardCardData(
      title: 'Design Library',
      description: 'Follow the visual direction and shared assets.',
      icon: Icons.design_services,
      color: Colors.deepOrange,
    ),
    DashboardCardData(
      title: 'Insights Hub',
      description: 'Review the latest analytics and user feedback.',
      icon: Icons.insights,
      color: Colors.purple,
    ),
    DashboardCardData(
      title: 'Roadmap',
      description: 'Plan major milestones and deliverable phases.',
      icon: Icons.map,
      color: Colors.blueGrey,
    ),
    DashboardCardData(
      title: 'Performance',
      description: 'Monitor KPIs and adoption across channels.',
      icon: Icons.show_chart,
      color: Colors.green,
    ),
  ];

  String _activeDrawer = 'Overview';

  List<String> get drawerItems => _drawerItems;

  List<DashboardCardData> get cards => _cards;

  String get activeDrawer => _activeDrawer;

  void selectMenu(String value) {
    if (_activeDrawer == value) return;
    _activeDrawer = value;
    notifyListeners();
  }
}

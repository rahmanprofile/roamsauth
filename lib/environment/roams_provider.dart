import 'package:flutter/material.dart';

class RoamsProvider {
  RoamsProvider._();

  static final RoamsProvider instance = RoamsProvider._();

  final List<EventView> _events = const [
    EventView(
      title: "CMM LOGIN",
      url: "http://localhost:5555/",
      metadata: "Secure authentication and access management for railway applications.",
      desc: "Verify OAuth 2.0 and PKCE authentication, authorization, token handling and secure application access.",
      icon: Icons.verified_user_rounded,
    ),
    EventView(
      title: "Watering PKCE",
      url: "https://roams.cris.org.in/wateringpkce/",
      metadata: "Secure PKCE-based authentication for railway train watering services.",
      desc: "Verify OAuth 2.0 and PKCE authentication, authorization, token handling and secure application access.",
      icon: Icons.water_drop_rounded,
    ),
    EventView(
      title: "Watering Dashboard",
      url: "https://roams.cris.org.in/wateringdashboard/",
      metadata: "Monitor train watering reports across stations, zones and depots.",
      desc: "Verify OAuth 2.0 and PKCE authentication, authorization, token handling and secure application access.",
      icon: Icons.water_drop_rounded,
    ),
    EventView(
      title: "RailCare",
      url: "https://roams.cris.org.in/railcare/",
      metadata: "Analyze train journey details, coach performance and Vande Bharat travel reports.",
      desc: "Verify OAuth 2.0 and PKCE authentication, authorization, token handling and secure application access.",
      icon: Icons.build_circle_rounded,
    ),
    EventView(
      title: "CMM Dashboard",
      url: "https://roams.cris.org.in/cmmdashboard/",
      metadata: "Access centralized railway materials reports, inventory insights and management analytics.",
      desc: "Verify OAuth 2.0 and PKCE authentication, authorization, token handling and secure application access.",
      icon: Icons.inventory_2_rounded,
    ),
    EventView(
      title: "RoamsApp",
      url: "https://roams.cris.org.in/roamsapp/",
      metadata: "Manage railway application roles, user access and authorization services.",
      desc: "Verify OAuth 2.0 and PKCE authentication, authorization, token handling and secure application access.",
      icon: Icons.analytics_rounded,
    ),
    EventView(
      title: "MuCare",
      url: "https://roams.cris.org.in/mucare/",
      metadata: "Monitor local train coach maintenance, inspections and maintenance activities.",
      desc: "Verify OAuth 2.0 and PKCE authentication, authorization, token handling and secure application access.",
      icon: Icons.engineering_rounded,
    ),
  ];

  EventView? returnValues({required String url}) {
    try {
      return _events.firstWhere((event) => event.url == url);
    } catch (_) {
      return null;
    }
  }

  List<EventView> get allEvents => List.unmodifiable(_events);
}

class EventView {
  final String url;
  final String title;
  final String metadata;
  final String desc;
  final IconData icon;

  const EventView({
    required this.url,
    required this.title,
    required this.metadata,
    required this.desc,
    required this.icon,
  });
}

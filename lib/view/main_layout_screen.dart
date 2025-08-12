import 'package:flutter/material.dart';

Widget buildBottomNavigation() {
  return Container(
    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 20),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(0.3),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        buildNavItem(Icons.directions_bike, true),
        buildNavItem(Icons.map, false),
        buildNavItem(Icons.shopping_cart, false),
        buildNavItem(Icons.person, false),
        buildNavItem(Icons.description, false),
      ],
    ),
  );
}

Widget buildNavItem(IconData icon, bool isSelected) {
  return Container(
    padding: EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: isSelected ? Color(0xFF4A90E2) : Colors.transparent,
      borderRadius: BorderRadius.circular(15),
    ),
    child: Icon(
      icon,
      color: Colors.white,
      size: 24,
    ),
  );
}
import 'package:flutter/material.dart';

class CategoryItem {
  final IconData icon;
  final String label;
  final bool isSelected;

  CategoryItem({
    required this.icon,
    required this.label,
    this.isSelected = false,
  });
}

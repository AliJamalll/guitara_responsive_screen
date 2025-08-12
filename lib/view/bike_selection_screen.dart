import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../model/bike_item_model.dart';
import '../model/category_item_model.dart';
import 'main_layout_screen.dart';

class BikeSelectionScreen extends StatefulWidget {
  @override
  _BikeSelectionScreenState createState() => _BikeSelectionScreenState();
}

class _BikeSelectionScreenState extends State<BikeSelectionScreen> {
  Set<int> favorites = {0, 2}; // Indices of favorite items
  int selectedCategory = 0;

  final List<CategoryItem> categories = [
    CategoryItem(icon: Icons.apps, label: 'All', isSelected: true),
    CategoryItem(icon: Icons.electric_bolt, label: 'Electric'),
    CategoryItem(icon: Icons.help_outline, label: 'Help'),
    CategoryItem(icon: Icons.terrain, label: 'Mountain'),
    CategoryItem(icon: Icons.flag, label: 'Racing'),
  ];

  final List<BikeItem> bikes = [
    BikeItem(
      id: 0,
      type: 'Road Bike',
      name: 'PEUGEOT - LR01',
      price: '\$1,999.99',
      imageAsset: 'assets/bike1.png', // استخدم صورة حقيقية
      hasDiscount: false,
    ),
    BikeItem(
      id: 1,
      type: 'Road Helmet',
      name: 'SMITH - Trade',
      price: '\$120',
      imageAsset: 'assets/helmet.png', // استخدم صورة حقيقية
      hasDiscount: false,
    ),
    BikeItem(
      id: 2,
      type: 'Mountain Bike',
      name: 'TREK - X01',
      price: '\$2,499.99',
      imageAsset: 'assets/bike2.png', // استخدم صورة حقيقية
      hasDiscount: false,
    ),
    BikeItem(
      id: 3,
      type: 'Electric Bike',
      name: 'TESLA - Model E',
      price: '\$3,299.99',
      imageAsset: 'assets/ebike.png', // استخدم صورة حقيقية
      hasDiscount: true,
    ),
  ];

  void toggleFavorite(int id) {
    setState(() {
      if (favorites.contains(id)) {
        favorites.remove(id);
      } else {
        favorites.add(id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF1a1a2e),
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [
                Color(0xFF1a1a2e),
                Color(0xFF16213e),
                Color(0xFF0f3460),
              ],
            ),
          ),
          child: Column(
            children: [
              _buildHeader(),
              _buildFeaturedBike(),
              _buildCategories(),
              Expanded(
                child: _buildBikesGrid(),
              ),
              buildBottomNavigation(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Choose Your Bike',
            style: TextStyle(
              color: Colors.white,
              fontSize: 28.sp,
              fontWeight: FontWeight.bold,
            ),
          ),
          Container(
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(0xFF4A90E2),
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Color(0xFF4A90E2).withOpacity(0.3),
                  blurRadius: 15,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Icon(
              Icons.search,
              color: Colors.white,
              size: 24,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedBike() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF4A90E2).withOpacity(0.8),
            Color(0xFF357ABD).withOpacity(0.6),
          ],
        ),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Color(0xFF4A90E2).withOpacity(0.3),
            blurRadius: 20,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          // Bike Image (placeholder)
          Container(
            height: 120.h,
            child: Icon(
              Icons.directions_bike,
              size: 80,
              color: Colors.white.withOpacity(0.9),
            ),
          ),
          SizedBox(height: 15.h),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '30% Off',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18.sp,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    return Container(
      height: 80.h,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 50),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = index == selectedCategory;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedCategory = index;
              });
            },
            child: Container(
              margin: EdgeInsets.only(right: 15),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: isSelected ? Color(0xFF4A90E2) : Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: Color(0xFF4A90E2).withOpacity(0.3),
                    blurRadius: 15,
                    offset: Offset(0, 5),
                  ),
                ] : null,
              ),
              child: Icon(
                category.icon,
                color: Colors.white,
                size: 24,
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildBikesGrid() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 15,
          mainAxisSpacing: 15,
        ),
        itemCount: bikes.length,
        itemBuilder: (context, index) {
          final bike = bikes[index];
          final isFavorite = favorites.contains(bike.id);

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withOpacity(0.1),
                width: 1,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Favorite Button
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () => toggleFavorite(bike.id),
                      child: Container(
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: isFavorite ? Color(0xFF4A90E2) : Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ),
                  ),

                  // Bike Image (placeholder)
                  Expanded(
                    child: Center(
                      child: Icon(
                        bike.type.contains('Helmet') ? Icons.sports_motorsports : Icons.directions_bike,
                        size: 50,
                        color: Colors.white.withOpacity(0.8),
                      ),
                    ),
                  ),

                  SizedBox(height: 10.h),

                  // Bike Type
                  Text(
                    bike.type,
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12.sp,
                    ),
                  ),

                  SizedBox(height: 5.h),

                  // Bike Name
                  Text(
                    bike.name,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5.h),

                  // Price
                  Text(
                    bike.price,
                    style: TextStyle(
                      color: Color(0xFF4A90E2),
                      fontSize: 14.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }


}
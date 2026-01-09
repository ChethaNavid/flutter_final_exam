import 'package:flutter/material.dart';
import 'package:flutter_final_exam/ui/screens/restaurant_comments_view.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  const RestaurantsView({super.key, required this.restaurants});

  final List<Restaurant> restaurants;

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  void openRestaurantDetail(Restaurant restaurant) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RestaurantCommentsView(restaurant: restaurant),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          spacing: 10,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: widget.restaurants.length,
                itemBuilder: (context, index) {
                  final menu = widget.restaurants[index];
                  return FoodCard(
                    name: menu.name,
                    type: menu.type.name.toUpperCase(),
                    color: menu.type.color,
                    openRestaurantDetail: () => openRestaurantDetail(menu),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class FoodCard extends StatelessWidget {
  final String name;
  final String type;
  final Color color;
  final VoidCallback openRestaurantDetail;

  const FoodCard({
    super.key,
    required this.name,
    required this.type,
    required this.color,
    required this.openRestaurantDetail,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: openRestaurantDetail,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(15.0),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name),

              Row(
                spacing: 20,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(width: 1, color: Colors.grey[100]!),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      spacing: 5,
                      children: [
                        Icon(Icons.star, color: Colors.purple, size: 15),
                        Text("0.0"),
                      ],
                    ),
                  ),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(width: 1),
                      color: color,
                    ),
                    child: Text(type),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

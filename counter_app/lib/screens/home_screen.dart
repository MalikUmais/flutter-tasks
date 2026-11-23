import 'package:counter_app/screens/detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:counter_app/screens/settings_screen.dart';
import 'package:counter_app/screens/about_screen.dart';

import '../data.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus Bites')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                for (var i = 0; i < dishes.length; i++)
                  ListTile(
                    title: Text(dishes[i].name),
                    subtitle: Text('Rs. ${dishes[i].price}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailScreen(dish: dishes[i]),//because we are passing the first dish as parameter not whole list 
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/settings'),
                  child: const Text('Settings'),
                ),
                OutlinedButton(
                  onPressed: () => Navigator.pushNamed(context, '/about'),
                  child: const Text('About'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

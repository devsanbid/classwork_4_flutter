import 'package:flutter/material.dart';
import 'arithmetic_screen.dart';
import 'image_screen.dart';
import 'palindrome_screen.dart';
import 'simple_interest_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // default
  int _selectedIndex = 0;

  List<Widget> lstBottomScreen = [
    const ArithmeticScreen(),
    const SimpleInterestScreen(),
    const ImageScreen(),
    const PalindromeScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: lstBottomScreen[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate), 
            label: "Arithmetic",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: "Interest",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.image), 
            label: "Images",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.text_fields),
            label: "Palindrome",
          ),
        ],
        selectedItemColor: Colors.yellow,
        backgroundColor: Colors.green,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:soft_drink/screen/widgets/soft_drink_widget.dart';

class MySoftDrinks extends StatefulWidget {
  const MySoftDrinks({super.key});

  @override
  State<MySoftDrinks> createState() => _MySoftDrinksState();
}

class _MySoftDrinksState extends State<MySoftDrinks> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Soft Drinks',
          style: TextStyle(
            color: Colors.black,
            fontSize: 30,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      extendBodyBehindAppBar: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFF0018),
              Colors.white,
              Color(0xFF0033A0),
              Colors.white,
              Color(0xFFFF7900),
              Colors.white,
              Color(0xFF009639),
            ],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16, top: 100),
          child: Column(
            children: const [
              SoftDrinkWidget(
                bottlePositionDifference: 0,
                softDrinkBackgroundColor: Color(0xFFB11226),
                logoImage: 'assets/logos/coca.png',
                bottleImage: 'assets/bottles/coca.png',
                softDrinkInfo:
                    'Classic and refreshing, the iconic red cola loved worldwide',
              ),
              SoftDrinkWidget(
                softDrinkBackgroundColor: Color(0xFF0033A0),
                logoImage: 'assets/logos/pepsi.png',
                bottleImage: 'assets/bottles/pepsi.png',
                softDrinkInfo:
                    'Bold, modern, and crisp cola with a smooth taste',
              ),
              SoftDrinkWidget(
                bottlePositionDifference: 40,
                softDrinkBackgroundColor: Color(0xFFFF7900),
                logoImage: 'assets/logos/fanta.png',
                bottleImage: 'assets/bottles/fanta.png',
                softDrinkInfo:
                    'Fun, fruity, and vibrant soda in a variety of flavors',
              ),
              SoftDrinkWidget(
                bottlePositionDifference: 0,
                softDrinkBackgroundColor: Color(0xFF009639),
                logoImage: 'assets/logos/sprite.png',
                bottleImage: 'assets/bottles/sprite.png',
                softDrinkInfo:
                    'Fun, fruity, and vibrant soda in a variety of flavors',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import 'home_page.dart';

class Intropage extends StatelessWidget {
  const Intropage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //logo
              Padding(
                padding: const EdgeInsets.all(25.0),
                child: Image.asset(
                  'assets/images_shop/download.png',
                  height: 240,
                ),
              ),
              const SizedBox(
                height: 48,
              ),

              //title
              Text(
                'just Do it ',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              //sub title
              const SizedBox(
                height: 24,
              ),
              Text(
                'Brand new sneakers  ',
                style: TextStyle(fontSize: 16, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
              //start now
              const SizedBox(
                height: 44,
              ),
              GestureDetector(
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (context) => HomePage())),
                child: Container(
                  decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(12)),
                  child: Padding(
                    padding: const EdgeInsets.all(25.0),
                    child: Center(
                        child: Text(
                      'Shop Now',
                      style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16),
                    )),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

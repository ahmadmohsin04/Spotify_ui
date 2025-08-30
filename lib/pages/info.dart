import 'package:flutter/material.dart';

class InfoPage extends StatelessWidget {
  const InfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      backgroundColor: const Color.fromARGB(255, 31, 30, 30),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(child: Text(
            'Developed by Ahmad Mohsin',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500
            ),
            )
            ),

             Center(child: Text(
            '2025 ©',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500
            ),
            )
            ),
        ],
      ),
    );
  }
}
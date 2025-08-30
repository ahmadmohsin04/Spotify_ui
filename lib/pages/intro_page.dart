import 'package:flutter/material.dart';
import 'package:spotify_clone_ui/pages/music_page.dart';

class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
      ),
      backgroundColor: const Color.fromARGB(255, 31, 30, 30),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Image.asset(
              'assets/spotifylogo.png',
              scale:5,
              ),
          ),
          const SizedBox(height: 80,),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder:(context) => MusicPage(),));
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 40,vertical: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                color: const Color.fromARGB(255, 21, 232, 10)
              ),
              child: Text(
                "Click here to listen",
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.w600
                ),
                ),
            ),
          )
        ],
      ),
    );
  }
}
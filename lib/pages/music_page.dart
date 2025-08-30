import 'package:flutter/material.dart';
import 'package:material_symbols_icons/symbols.dart';
import 'package:spotify_clone_ui/pages/info.dart';
import 'package:spotify_clone_ui/pages/intro_page.dart';

class MusicPage extends StatefulWidget {
  const MusicPage({super.key});

  @override
  State<MusicPage> createState() => _MusicPageState();
}

class _MusicPageState extends State<MusicPage> {
  double _currentPosition = 45.0; // Current position in seconds
  double _totalDuration = 180.0; // Total duration in seconds

  String _formatDuration(double seconds) {
    int minutes = (seconds / 60).floor();
    int remainingSeconds = (seconds % 60).floor();
    return '${minutes}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 31, 30, 30),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: IconThemeData(
          color: Colors.white
        ),
        leading: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder:(context) => IntroPage(),));
            },
            child: Icon(
              Symbols.keyboard_arrow_down,
              weight: 250,
              size: 50,
              ),
          ),
        ),

        title: Text(
          'P-POP CULTURE',
          style: TextStyle(
            color: Colors.white,
            fontSize: 17,
            fontWeight: FontWeight.w800
          ),
        ),

        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 30.0),
            child: GestureDetector(
              onTap: () {
                Navigator.push(context, MaterialPageRoute(builder:(context) => InfoPage(),));
              },
              child: Icon(
                Symbols.more_horiz,
                weight: 900,
              ),
            ),
          )
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.only(left: 10.0,right: 10),
        child: Stack(
          children: [
            //Image
            Align(
              alignment: AlignmentDirectional(0, -0.77),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  'assets/karanaujla.jpeg',
                  scale: 1.7,
                  ),
              ),
            ),
            //song name
            Align(
              alignment: AlignmentDirectional(-0.9, 0.25),
              child: Text(
                "HIM.",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 28,
                  fontWeight: FontWeight.w700
                ),
              
              ),
            ),
            //artist name
            Align(
              alignment: AlignmentDirectional(-0.86, 0.32),
              child: Text(
                "Karan Aujla, Ikky",
                style: TextStyle(
                  color: const Color.fromARGB(255, 194, 192, 192),
                  fontSize: 17,
                  fontWeight: FontWeight.w400
                ),
              
              ),
            ),
            //+ icon
            Align(
              alignment: AlignmentDirectional(0.9, 0.282),
              child: Icon(
                Symbols.add_circle,
                color: Colors.white,
                weight: 600,
                size: 40,
                ),
            ),
            
            // Music Slider
            Align(
              alignment: AlignmentDirectional(0, 0.45),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 0.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Slider
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        activeTrackColor: Colors.white,
                        inactiveTrackColor: const Color.fromARGB(255, 80, 80, 80),
                        thumbColor: Colors.white,
                        overlayColor: Colors.white.withOpacity(0.2),
                        thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6.0),
                        trackHeight: 2.0,
                      ),
                      child: Slider(
                        value: _currentPosition,
                        min: 0.0,
                        max: _totalDuration,
                        onChanged: (double value) {
                          setState(() {
                            _currentPosition = value;
                          });
                        },
                      ),
                    ),
                  
                  ],
                ),
              ),
            ),

            Align(
              alignment: AlignmentGeometry.directional(-0.86, 0.48),
              child: Text(
                "0:45",
                style: TextStyle(
                  color: const Color.fromARGB(255, 194, 192, 192),
                  fontSize:14 
                ),
              
              ),
            ),

              Align(
              alignment: AlignmentGeometry.directional(0.86, 0.48),
              child: Text(
                "3:00",
                style: TextStyle(
                  color: const Color.fromARGB(255, 194, 192, 192),
                  fontSize:14 
                ),
              
              ),
            ),

            Align(
              alignment: AlignmentGeometry.directional(-0.9, 0.62),
              child: Icon(
                Symbols.shuffle,
                size: 30,
                weight: 500,
                color: const Color.fromARGB(255, 21, 232, 10)
              ),
            ),

            Align(
              alignment: AlignmentGeometry.directional(-0.5, 0.635),
              child: Icon(
                Icons.skip_previous,
                color: Colors.white,
                size: 60,
              ),
            ),

              Align(
              alignment: AlignmentGeometry.directional(0, 0.635),
              child: Container(
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white
                ),
                child: Icon(
                  Icons.pause,
                  weight: 200,
                  color: Colors.black,
                  size: 50,
                ),
              ),
            ),

              Align(
              alignment: AlignmentGeometry.directional(0.5, 0.635),
              child: Icon(
                Icons.skip_next,
                color: Colors.white,
                size: 60,
              ),
            ),

               Align(
              alignment: AlignmentGeometry.directional(0.9, 0.619),
              child: Icon(
                Symbols.timer,
                color: Colors.white,
                weight:500,
                size: 30,
              ),
            ),

              Align(
              alignment: AlignmentGeometry.directional(-0.9, 0.82),
              child: Icon(
                Symbols.speaker_group,
                color: Colors.white,
                weight:700,
                size: 25,
              ),
            ),

           Align(
              alignment: AlignmentGeometry.directional(0.9, 0.82),
              child: Icon(
                Symbols.ios_share,
                color: Colors.white,
                weight:700,
                size: 25,
              ),
            ),
        
          ],
        ),
      ),
    );
  }
}
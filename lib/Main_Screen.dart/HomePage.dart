import 'package:flutter/material.dart';
import 'dart:async';
import 'package:animated_text_kit/animated_text_kit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final PageController _pageController = PageController();
  final PageController _pageController2 = PageController();
  int _currentIndex = 0;
  int _currentIndex2 = 0;

  late Timer _timer;
  late Timer _timer2; 
  bool _isHovered = false; // to track mouse hover

  final List<String> imagePath = [
    'assets/zero.webp',
    'assets/first.webp',
    'assets/second.jpg',
    'assets/third.webp',
    'assets/two.jpg',
    'assets/six.webp',
  ];
  final List<String> vedaimagePath = [
 'assets/one.webp',
    'assets/twoo.jpg',
    'assets/three.jpg',
    'assets/one.webp',
    'assets/twoo.jpg',
    'assets/three.jpg',
    'assets/one.webp',
    'assets/twoo.jpg',
    'assets/three.jpg',
    
    
  
  ];

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 3), (timer) {
      if (_currentIndex < imagePath.length - 1) {
        _currentIndex++;
      } else {
        _currentIndex = 0;
      }
      _pageController.animateToPage(
        _currentIndex,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
      _timer2 = Timer.periodic(const Duration(seconds: 3),(timer) {
        if(_currentIndex2 < vedaimagePath.length -1){
          _currentIndex2++;
        } else {
          _currentIndex2 = 0;
        }
        _pageController2.animateToPage(
          _currentIndex2,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      });
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _timer2.cancel();
    _pageController.dispose();
    _pageController2.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: const Text(
          "Welcome to #VEDA",
          style: TextStyle(color: Colors.white, fontSize: 25),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            color: Colors.white,
            iconSize: 30,
            onPressed: () {},
          )
        ],
      ),
      backgroundColor: const Color.fromARGB(255, 25, 1, 47),
      body: SingleChildScrollView(
        child: Column(
          
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
  padding: const EdgeInsets.only(left: 20, top: 20),
  child: SizedBox(
    width: 200, // give it a fixed width or use MediaQuery for flexible width
    child: AnimatedTextKit(
      animatedTexts: [
        TypewriterAnimatedText(
          '',
          textStyle: const TextStyle(
            color: Colors.white,
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
          speed: const Duration(milliseconds: 120), // typing speed
          cursor: '|', // blinking cursor
        ),
      ],
      totalRepeatCount: 1,          // play once
      displayFullTextOnTap: true,   // show full text on tap
      stopPauseOnTap: true,         // stop on tap
    ),
  ),
),


            const SizedBox(height: 20),
            
            // 👇 Hoverable Floating Box
            MouseRegion(
              onEnter: (_) => setState(() => _isHovered = true),
              onExit: (_) => setState(() => _isHovered = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color.fromARGB(255, 244, 246, 249).withOpacity(0.6), // deep blue shadow
                      blurRadius: _isHovered ? 30 : 15, // stronger blur on hover
                      spreadRadius: _isHovered ? 6 : 3,
                      offset: const Offset(0, 8), // shadow position
                    ),
                  ],
                ),
                transform: _isHovered
                    ? Matrix4.translationValues(0, -10, 0) // float up on hover
                    : Matrix4.identity(),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: PageView.builder(
                    controller: _pageController,
                    itemCount: imagePath.length,
                    itemBuilder: (context, index) {
                      return Image.asset(
                        imagePath[index],
                        fit: BoxFit.cover,
                      );
                    },
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            Text("     The journey of veda",style: TextStyle(color: Colors.white,fontSize: 25),),
            SizedBox(height: 10,),
            Padding(padding: EdgeInsets.only(left: 20),
            child: Container(
              height: 100,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: Colors.white, width: 2),
                
                
              ),
              child: Center(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Veda 2k25 is a National Technology festival and aims to bring together the brightest minds in technology and innovation.",style: TextStyle(color: Colors.white,fontSize: 15),),
              )),
            ),

               
            
            ),
            SizedBox(height: 10,),
            Padding(padding: EdgeInsets.only(left: 70),
            child: Container(
              height: 100,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: Colors.white, width: 2),
                
                
              ),
              child: Center(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Veda 2k25 brings togeher a diverse range of department-specific events, each designed to challenge, inspire and foster innovation among the students",style: TextStyle(color: Colors.white,fontSize: 15),),
              )),
            ),

               
            
            ),
            SizedBox(height: 10,),
            Padding(padding: EdgeInsets.only(left: 20),
            child: Container(
              height: 100,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: Colors.white, width: 2),
                
                
              ),
              child: Center(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Participants can choose from a wide variety of events based on their interests and expertise and showcasing their skills",style: TextStyle(color: Colors.white,fontSize: 15),),
              )),
            ),

               
            
            ),
            SizedBox(height: 10,),
            Padding(padding: EdgeInsets.only(left: 70),
            child: Container(
              height: 100,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: Colors.white, width: 2),
                
                
              ),
              child: Center(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("To participate in any of the events at Veda Fest, you'll need to complete the online registraion form, The form is simle and user friendly",style: TextStyle(color: Colors.white,fontSize: 15),),
              )),
            ),

               
            
            ),
            SizedBox(height: 10,),
            Padding(padding: EdgeInsets.only(left: 20),
            child: Container(
              height: 100,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: Colors.white, width: 2),
                
                
              ),
              child: Center(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Once you have selected your events, the final step is to complete the payment through out secure online gateway. The fee covers participation in multiple events",style: TextStyle(color: Colors.white,fontSize: 15),),
              )),
            ),

               
            
            ),
            SizedBox(height: 10,),
            Padding(padding: EdgeInsets.only(left: 70),
            child: Container(
              height: 100,
              width: 300,
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.all(Radius.circular(20)),
                border: Border.all(color: Colors.white, width: 2),
                
                
              ),
              child: Center(child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Our payment gateway is designed to provide a safe and seamless transaction experiance.All transactions are protected with SSL encryption",style: TextStyle(color: Colors.white,fontSize: 15),),
              )),
            ),
          


               
            
            ),
            Text("   #VEDA Presents",style: TextStyle(color: Colors.white,fontSize: 25),),
            SizedBox(height: 20,),
             MouseRegion(
              onEnter: (_) => setState(() => _isHovered = true),
              onExit: (_) => setState(() => _isHovered = false),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 20),
                height: 250,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.shade900.withOpacity(0.6), // deep blue shadow
                      blurRadius: _isHovered ? 30 : 15, // stronger blur on hover
                      spreadRadius: _isHovered ? 6 : 3,
                      offset: const Offset(0, 8), // shadow position
                    ),
                  ],
                ),
                transform: _isHovered
                    ? Matrix4.translationValues(0, -10, 0) // float up on hover
                    : Matrix4.identity(),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: PageView.builder(
                   controller: _pageController2,         
                    itemCount: vedaimagePath.length,
                    itemBuilder: (context, index) {
                      return Image.asset(
                        vedaimagePath[index],
                        fit: BoxFit.fill,
                      );
                    },
                  ),
                ),
              ),
              
            ),
            Text("    "),
            Text("    "),
            
  
          ],
           
        ),
      ),
    );
  }
}

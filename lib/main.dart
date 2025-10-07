import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:device_preview/device_preview.dart';
import 'Main_Screen.dart/HomePage.dart';
import 'Main_Screen.dart/Event_Registration.dart';
import 'Main_Screen.dart/Registred_Events.dart';
import 'Main_Screen.dart/Profile_Page.dart';
void main() {
  runApp(DevicePreview(enabled: true, builder: (context) => const MyApp(),),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.lightBlue,
        scaffoldBackgroundColor: const Color(0xFFF2F2F2),
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _page = 0;
  final List<Widget> _screens = [
  HomePage(),
  DepartmentListScreen(),
  Registred_Events(),
  Profile_Page(),
  
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,

      body: _screens[_page],
      bottomNavigationBar: CurvedNavigationBar(
        index:  _page,
        height: 60,
        backgroundColor: Colors.transparent,
        color: const Color.fromARGB(255, 7, 3, 19),
        buttonBackgroundColor: const Color.fromARGB(255, 1, 1, 2),
        animationDuration: const Duration(milliseconds: 400),
        animationCurve: Curves.linear,
        items: <Widget>[
          Icon(Icons.home,color: Colors.white,size: 30,),
          Icon(Icons.event,color: Colors.white,size: 30,),
          Icon(Icons.app_registration,color: Colors.white,size: 30),
          Icon(Icons.person,color: Colors.white,size: 30,)
        ],
        onTap: (index){
          setState(() {
            _page = index;
          });
        },
        ),
    );
  }
}

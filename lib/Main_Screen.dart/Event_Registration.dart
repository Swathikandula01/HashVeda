import 'package:flutter/material.dart';
class Event_Registration extends StatefulWidget {
  const Event_Registration({super.key});

  @override
  State<Event_Registration> createState() => _Event_RegistrationState();
}

class _Event_RegistrationState extends State<Event_Registration> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Event Registration Page"),
      )
    );
  }
}
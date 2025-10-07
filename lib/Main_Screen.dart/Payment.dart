import 'package:flutter/material.dart';
class Payment_Section extends StatefulWidget {
  const Payment_Section({super.key});

  @override
  State<Payment_Section> createState() => _Payment_SectionState();
}

class _Payment_SectionState extends State<Payment_Section> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Payment Section"),
      ),
      body: Center(
        child: Text("Payment Section Content"),
      ),
    );
  }
}
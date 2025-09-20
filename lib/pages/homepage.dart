import 'package:flutter/material.dart';
import 'package:profile_card/widgets/custom_card.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Profile Card'), elevation: 0),
      body: SafeArea(child: CustomCard()),
    );
  }
}

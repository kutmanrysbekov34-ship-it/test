import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_course/dice_app/dice_widget.dart';

class DiceScreen extends StatefulWidget {
  const DiceScreen({super.key});

  @override
  State<DiceScreen> createState() => _DiceScreenState();
}

class _DiceScreenState extends State<DiceScreen> {
  int rightDice = 1;
  int leftDice = 2;
  void rollDice() {
    setState(() {
      leftDice = Random().nextInt(6) + 1;
      rightDice = Random().nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffffe93d),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 8,
        centerTitle: true,
        title: Text(
          "Тапшырма 5",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsetsGeometry.symmetric(horizontal: 16),
          child: Row(
            children: [
              DiceWidget(diceNumber: leftDice, onTap: rollDice),

              const SizedBox(width: 16),
              DiceWidget(diceNumber: rightDice, onTap: rollDice),
            ],
          ),
        ),
      ),
    );
  }
}

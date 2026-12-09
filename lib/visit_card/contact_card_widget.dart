import 'package:flutter/material.dart';

class ContactCardWidget extends StatelessWidget {
  final IconData icon;
  final String text;

  const ContactCardWidget({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 24.0),

      child: Row(
        children: [
          Icon(icon, color: const Color(0xff056c5c), size: 28),
          const SizedBox(width: 16),
          Text(
            text,
            style: const TextStyle(fontSize: 20, color: Color(0xff056c5c)),
          ),
        ],
      ),
    );
  }
}

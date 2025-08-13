import 'package:flutter/material.dart';

class Custombutton extends StatelessWidget {
  const Custombutton({super.key,required this.textbutton,required this .onTap});
  final String textbutton;
  final VoidCallback? onTap ;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 45,
        decoration: BoxDecoration(
            color: Colors.white, borderRadius: BorderRadius.circular(6)),
        child: Center(
          child: Text(
            textbutton,
            style: TextStyle(fontSize: 20),
          ),
        ),
      ),
    );
  }
}

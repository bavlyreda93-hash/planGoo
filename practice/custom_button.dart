import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final String btnText;
  final void Function() onPressed;

  const CustomButton({super.key, required this.btnText,required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
            onPressed: onPressed, 
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.orangeAccent,
            foregroundColor: Colors.white
          ),
          child: Text(
            btnText,
          ),
          );
  }
}
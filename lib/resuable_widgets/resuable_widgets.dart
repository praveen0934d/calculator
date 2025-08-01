import 'package:flutter/material.dart';

ElevatedButton resuableButton(BuildContext context,String text,VoidCallback OnPressed) {
  return ElevatedButton
  (
    onPressed: OnPressed,
    child: Text("$text"),
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.blue, // 🔹 Button color
      foregroundColor: Colors.white, // 🔸 Text/icon color
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12), // 🔺 Rounded corners
      ),
      elevation: 6, // 🔸 Shadow depth
    ),
  );
}

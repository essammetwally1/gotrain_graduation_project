import 'package:flutter/material.dart';

void makeSnackbar(BuildContext context, String title) {
  final snackBar = SnackBar(
    content: Text(
      title,
      style: TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    backgroundColor: Colors.red,
    behavior: SnackBarBehavior.floating,
    margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
    duration: const Duration(seconds: 3),
    action: SnackBarAction(
      label: 'Dismiss',
      textColor: Colors.white,
      onPressed: () {
        // Optional: Do something on dismiss
      },
    ),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}

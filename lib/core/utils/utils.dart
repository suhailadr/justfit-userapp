import 'dart:math';

import 'package:flutter/material.dart';
import 'package:justfit_userapp/core/common/constants.dart';

class AppUtility {
  static String generateRandomUserId() {
    final Random random = Random();
    const String characters =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz';
    const int length = 10;
    String userId = '';

    for (int i = 0; i < length; i++) {
      final int randomIndex = random.nextInt(characters.length);
      userId += characters[randomIndex];
    }
    return userId;
  }

  static List<int> generateYears(int startYear, int endYear) {
    List<int> years = [];
    for (int year = startYear; year <= endYear; year++) {
      years.add(year);
    }
    return years;
  }

  static String capitalizeFirstLetter(String input) {
    if (input.isEmpty) return input;
    return input[0].toUpperCase() + input.substring(1);
  }

  static Widget icon(String text, IconData icon, String description) {
    return SizedBox(
      width: 100,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Icon(
            icon,
            color: Colors.white,
            size: 50,
          ),
          sh(5),
          Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
          sh(5),
          Text(
            description,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

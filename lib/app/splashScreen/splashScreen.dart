import 'package:flutter/material.dart';

import '../../core/utils/app_colors.dart';
import '../../core/utils/widgets/app_title.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/logo.png'),
            AppTitle('Just Fit'),
          ],
        ),
      ),
    );
  }
}

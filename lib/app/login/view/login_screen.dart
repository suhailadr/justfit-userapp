import 'package:flutter/material.dart';
import 'package:justfit_userapp/core/utils/app_colors.dart';
import 'package:justfit_userapp/core/utils/size_extenstion.dart';
import 'package:justfit_userapp/core/utils/widgets/app_title.dart';
import 'package:justfit_userapp/core/utils/widgets/app_text.dart';
import 'package:lucide_icons/lucide_icons.dart';

import '../../../core/utils/widgets/app_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(
                'assets/images/logo.png',
                scale: 2,
              ),
              30.height,
              AppTitle(
                'Hello, Welcome ',
                size: 36,
              ),
              AppText(
                'Let’s log in now to access Just Fit',
                size: 16,
                color: AppColors.subtitleFontColor,
              ),
              20.height,
              Align(
                alignment: Alignment.centerLeft,
                child: AppText(
                  'Mobile Number',
                  size: 16,
                  bold: FontWeight.w400,
                ),
              ),
              5.height,
              const AppTextField(
                prefixIcon: LucideIcons.phone,
                hintText: 'Your Number',
              ),
              15.height,
              MaterialButton(
                color: AppColors.primaryButtonColor,
                minWidth: double.infinity,
                height: 48,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                onPressed: () {},
                child: AppText(
                  'Request OTP',
                  size: 16,
                  bold: FontWeight.w500,
                  color: const Color(0xFF1A1E1A),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}

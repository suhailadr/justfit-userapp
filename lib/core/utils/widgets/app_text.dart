import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:justfit_userapp/core/utils/app_colors.dart';

class AppText extends Text {
  AppText(
    super.data, {
    super.key,
    TextOverflow? overflow,
    double size = 14,
    Color color = AppColors.white,
    FontWeight bold = FontWeight.w400,
    TextAlign align = TextAlign.center,
  }) : super(
          style: GoogleFonts.getFont(
            'DM Sans',
            color: color,
            fontSize: size,
            fontWeight: bold,
          ),
          textAlign: align,
        );
}

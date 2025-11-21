import 'package:flutter/material.dart';
import 'package:justfit_userapp/core/utils/app_colors.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTitle extends Text {
  AppTitle(
    super.data, {
    super.key,
    TextOverflow? overflow,
    double size = 36,
    Color color = AppColors.white,
    FontWeight bold = FontWeight.w500,
    TextAlign align = TextAlign.center,
  }) : super(
          // style: TextStyle(
          //   color: color,
          //   fontSize: size,
          //   wordSpacing: 1,
          //   fontWeight: bold,
          //   overflow: overflow,
          // ),
          style: GoogleFonts.getFont(
            'DM Sans',
            color: color,
            fontSize: size,
            fontWeight: bold,
          ),
          textAlign: align,
        );
}

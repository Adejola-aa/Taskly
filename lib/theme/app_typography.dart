import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_sizes.dart';

class AppTypography {
  AppTypography._();

  static const String _sansFamily = 'PlusJakartaSans';
  static const String _monoFamily = 'JetBrainsMono';

  // DISPLAY & HEADINGS (PlusJakartaSans)
  static const TextStyle splashTitle = TextStyle(
    fontFamily: _sansFamily,
    fontSize: AppSizes.fontSizeHero,
    fontWeight: FontWeight.w800,
    height: 1.05,
    letterSpacing: -0.8,
    color: AppColors.onDarkSurface,
  );

  static const TextStyle display = TextStyle(
    fontFamily: _sansFamily,
    fontSize: AppSizes.fontSizeDisplay,
    fontWeight: FontWeight.w800,
    height: 1.12,
    letterSpacing: -0.7,
    color: AppColors.onDarkSurface,
  );

  static const TextStyle headline = TextStyle(
    fontFamily: _sansFamily,
    fontSize: 26.0,
    fontWeight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.6,
    color: AppColors.onDarkSurface,
  );

  static const TextStyle title = TextStyle(
    fontFamily: _sansFamily,
    fontSize: AppSizes.fontSizeLg,
    fontWeight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.2,
    color: AppColors.onDarkSurface,
  );

  // BODY & LABELS (PlusJakartaSans)
  static const TextStyle body = TextStyle(
    fontFamily: _sansFamily,
    fontSize: AppSizes.fontSizeSm,
    fontWeight: FontWeight.w500,
    height: 1.45,
    color: AppColors.onDarkSurfaceVariant,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: _sansFamily,
    fontSize: AppSizes.fontSizeXs,
    fontWeight: FontWeight.w400,
    height: 1.35,
    color: AppColors.textMuted,
  );

  static const TextStyle button = TextStyle(
    fontFamily: _sansFamily,
    fontSize: AppSizes.fontSizeMd,
    fontWeight: FontWeight.w800,
    letterSpacing: -0.1,
    color: AppColors.inkDark,
  );

  // MONOSPACE METADATA & STATUS (JetBrainsMono)
  static const TextStyle monoStatus = TextStyle(
    fontFamily: _monoFamily,
    fontSize: AppSizes.fontSizeXs,
    fontWeight: FontWeight.w500,
    letterSpacing: 0.3,
    color: AppColors.onDarkSurfaceVariant,
  );

  static const TextStyle monoBadge = TextStyle(
    fontFamily: _monoFamily,
    fontSize: 10.0,
    fontWeight: FontWeight.w600,
    letterSpacing: 0.4,
    color: Color(0xFFBFDBFE),
  );

  // MATERIAL TEXT THEME MAPPING
  static const TextTheme textTheme = TextTheme(
    displayLarge: splashTitle,
    headlineMedium: headline,
    titleLarge: display,
    titleMedium: title,
    bodyMedium: body,
    bodySmall: bodySmall,
    labelLarge: button,
    labelSmall: monoStatus,
  );
}

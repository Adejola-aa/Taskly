import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'app_colors.dart';
import 'app_sizes.dart';
import 'app_typography.dart';

class AppTheme {
  AppTheme._();

  static ThemeData get theme {
    const colorScheme = ColorScheme.dark(
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryDark,
      onPrimaryContainer: AppColors.onPrimary,
      secondary: AppColors.secondary,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: AppColors.electricCobalt,
      onSecondaryContainer: AppColors.white,
      surface: AppColors.darkSurface,
      onSurface: AppColors.onDarkSurface,
      surfaceContainerHighest: AppColors.darkSurfaceVariant,
      onSurfaceVariant: AppColors.onDarkSurfaceVariant,
      error: AppColors.error,
      onError: AppColors.onError,
      outline: AppColors.darkBorder,
      outlineVariant: AppColors.glassBorder,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'PlusJakartaSans',
      scaffoldBackgroundColor: AppColors.skyBottom,
      colorScheme: colorScheme,
      textTheme: AppTypography.textTheme,
      dividerTheme: const DividerThemeData(
        thickness: AppSizes.dividerHeight,
        color: AppColors.glassBorder,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.transparent,
        elevation: 0,
        toolbarHeight: AppSizes.appBarHeight,
        systemOverlayStyle: SystemUiOverlayStyle.light,
      ),
    );
  }
}

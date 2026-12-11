import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // CORE BRAND & ACCENT COLORS
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryDark = Color(0xFF5B52F5);
  static const Color primaryLight = Color(0xFF8B7CFF);
  static const Color onPrimary = Color(0xFFFFFFFF);

  static const Color electricCobalt = Color(0xFF1D63FF);
  static const Color cobaltDeep = Color(0xFF1E40AF);
  static const Color brandIndigo = Color(0xFF5856D6);
  static const Color brandRoyal = Color(0xFF3B5BDB);

  static const Color secondary = Color(0xFF8B7CFF);
  static const Color secondaryLight = Color(0xFFA599FF);
  static const Color onSecondary = Color(0xFFFFFFFF);

  // UNIFIED DARK / TRANSLUCENT SAPPHIRE SURFACES
  static const Color skyTop = Color(0xFF071033);
  static const Color skyMid = Color(0xFF05091E);
  static const Color skyBottom = Color(0xFF03050C);
  static const Color skyGlowBlue = Color(0xFF2563EB);

  static const Color darkSurface = Color(0xFF1F2937);
  static const Color onDarkSurface = Color(0xFFF8FAFC);
  static const Color darkSurfaceVariant = Color(0xFF273244);
  static const Color onDarkSurfaceVariant = Color(0xFFCBD5E1);

  static const Color inputBackground = Color(0xFF101836);
  static const Color softSurface = Color(0xFF162042);

  // Translucent Glass & Frost Overlays
  static const Color glassLightFill = Color(0x1AFFFFFF);
  static const Color glassSubtleFill = Color(0x08FFFFFF);
  static const Color glassBorder = Color(0x21FFFFFF);
  static const Color frostTop = Color(0xFFFFFFFF);
  static const Color frostMid = Color(0xFFF1F5F9);
  static const Color frostBottom = Color(0xFFCBD5E1);

  // TEXT COLORS
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFB0B3C0);
  static const Color textMuted = Color(0xFF8B9BB4);

  static const Color inkDark = Color(0xFF0F172A);
  static const Color inkMuted = Color(0xFF64748B);

  // PRIORITY & STATUS COLORS
  static const Color highPriority = Color(0xFFFF5A5F);
  static const Color mediumPriority = Color(0xFFFFB547);
  static const Color lowPriority = Color(0xFF57C084);

  static const Color success = Color(0xFF57C084);
  static const Color warning = Color(0xFFFFB547);
  static const Color error = Color(0xFFFF5A5F);
  static const Color onError = Color(0xFFFFFFFF);
  static const Color info = Color(0xFF4D96FF);
  static const Color dangerSoft = Color(0xFFFB7185);

  // CATEGORY COLORS
  static const Color categoryPurple = Color(0xFF8B7CFF);
  static const Color categoryGreen = Color(0xFF4FD1A5);
  static const Color categoryOrange = Color(0xFFFFA94D);
  static const Color categoryRed = Color(0xFFFF6B6B);
  static const Color categoryBlue = Color(0xFF4D96FF);

  // BORDERS, DIVIDERS, BUTTONS & ICONS
  static const Color darkBorder = Color(0xFF2D3748);
  static const Color buttonPrimary = primary;
  static const Color buttonDisabled = Color(0xFF334155);

  static const Color iconPrimary = onDarkSurface;
  static const Color iconSecondary = textMuted;
  static const Color iconAccent = primary;

  // NEUTRALS
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Colors.transparent;
}

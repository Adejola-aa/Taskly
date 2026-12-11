import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppGradients {
  AppGradients._();

  static const LinearGradient skyBase = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.0, 0.48, 1.0],
    colors: [AppColors.skyTop, AppColors.skyMid, AppColors.skyBottom],
  );

  static const LinearGradient brandBadge = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.48, 1.0],
    colors: [
      AppColors.brandIndigo,
      AppColors.brandRoyal,
      AppColors.electricCobalt,
    ],
  );

  static const LinearGradient frostMetallic = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.52, 1.0],
    colors: [AppColors.frostTop, AppColors.frostMid, AppColors.frostBottom],
  );

  static const LinearGradient cobaltGlow = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.52, 1.0],
    colors: [
      AppColors.skyGlowBlue,
      AppColors.electricCobalt,
      AppColors.cobaltDeep,
    ],
  );
}

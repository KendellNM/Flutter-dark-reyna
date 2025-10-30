import 'package:flutter/material.dart';

@immutable
class CustomColors extends ThemeExtension<CustomColors> {
  final Color? success;
  final Color? danger;

  const CustomColors({this.success, this.danger});

  @override
  CustomColors copyWith({Color? success, Color? danger}) {
    return CustomColors(
      success: success ?? this.success,
      danger: danger ?? this.danger,
    );
  }

  @override
  CustomColors lerp(ThemeExtension<CustomColors>? other, double t) {
    if (other is! CustomColors) return this;
    return CustomColors(
      success: Color.lerp(success, other.success, t),
      danger: Color.lerp(danger, other.danger, t),
    );
  }
}

class AppTheme {
  static final lightTheme = ThemeData(
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: Colors.blue,
      secondary: Colors.blueAccent,
    ),
    extensions: const [
      CustomColors(success: Colors.green, danger: Colors.red),
    ],
  );

  static final darkTheme = ThemeData(
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: Colors.deepPurple,
      secondary: Colors.purpleAccent,
    ),
    extensions: const [
      CustomColors(success: Colors.lightGreen, danger: Colors.redAccent),
    ],
  );
}

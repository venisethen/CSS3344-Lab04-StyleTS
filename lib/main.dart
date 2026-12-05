import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

import 'aesthetic_screen.dart';
import 'auth_screen.dart';
import 'database.dart';
import 'models.dart';
import 'theme.dart';
import 'theme_prefs.dart';
import 'wardrobe_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  db = await AppDatabase.open();

  final isDarkMode = await ThemePrefs.loadThemeMode();

  runApp(StyleApp(initialDarkMode: isDarkMode));
}

class StyleApp extends StatefulWidget {
  final bool initialDarkMode;

  const StyleApp({super.key, this.initialDarkMode = true});

  @override
  State<StyleApp> createState() => _StyleAppState();
}

class _StyleAppState extends State<StyleApp> {
  User? _user;
  bool _changingStyle = false;
  late bool _isDarkMode;

  @override
  void initState() {
    super.initState();
    _isDarkMode = widget.initialDarkMode;
  }

  // STAGE 6: Toggle and save the selected theme.
  Future<void> _toggleTheme() async {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });

    await ThemePrefs.saveThemeMode(_isDarkMode);
  }

  void _onLogin(User u) => setState(() {
    _user = u;
    _changingStyle = false;
  });

  void _onAestheticSaved(String id) => setState(() {
    _user = User(_user!.id, _user!.email, id);
    _changingStyle = false;
  });

  void _logout() => setState(() => _user = null);

  @override
  Widget build(BuildContext context) {
    final a = aestheticById(_user?.aesthetic);

    final accent = a == null ? AppColors.brand : Color(a.color);

    // Which screen to show: login -> picker -> wardrobe.
    Widget screen;

    if (_user == null) {
      screen = AuthScreen(onLogin: _onLogin);
    } else if (_user!.aesthetic == null || _changingStyle) {
      screen = AestheticPickerScreen(
        user: _user!,
        onSaved: _onAestheticSaved,
        onCancel: _user!.aesthetic == null
            ? null
            : () => setState(() => _changingStyle = false),
        onLogout: _logout,
      );
    } else {
      screen = WardrobeScreen(
        key: ValueKey('${_user!.id}-${_user!.aesthetic}'),
        user: _user!,
        onChangeStyle: () => setState(() {
          _changingStyle = true;
        }),
        onLogout: _logout,
        isDarkMode: _isDarkMode,
        onToggleTheme: _toggleTheme,
      );
    }

    return MaterialApp(
      title: 'StyleTS',
      debugShowCheckedModeBanner: false,

      // STAGE 6: Light and Dark themes.
      theme: appTheme(accent, isDarkMode: false),

      darkTheme: appTheme(accent, isDarkMode: true),

      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // Adjust Android system bars according to the theme.
      builder: (context, child) {
        final overlayStyle = _isDarkMode
            ? SystemUiOverlayStyle.light
            : SystemUiOverlayStyle.dark;

        return AnnotatedRegion<SystemUiOverlayStyle>(
          value: overlayStyle.copyWith(
            statusBarColor: Colors.transparent,

            statusBarIconBrightness: _isDarkMode
                ? Brightness.light
                : Brightness.dark,

            systemNavigationBarColor: _isDarkMode
                ? AppColors.bg
                : AppColors.lightBg,

            systemNavigationBarIconBrightness: _isDarkMode
                ? Brightness.light
                : Brightness.dark,
          ),
          child: child!,
        );
      },

      // Screens fade and slide in when they change.
      home: AnimatedSwitcher(
        duration: const Duration(milliseconds: 350),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,

        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween(
              begin: const Offset(0, 0.03),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),

        child: screen,
      ),
    );
  }
}

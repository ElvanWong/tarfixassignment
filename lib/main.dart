import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'role_selection_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://qlwgbktdsdyfeminucrs.supabase.co',
    anonKey: 'sb_publishable_0Hp_J9ggpI5QzjPSYsM6Ug_6q7zeW_d',
  );
  runApp(const TarFixApp());
}

class TarFixApp extends StatelessWidget {
  const TarFixApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TAR-Fix',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF14346B),
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF14346B),
          primary: const Color(0xFF14346B),
          secondary: const Color(0xFFC8102E),
        ),
        useMaterial3: true,
      ),
      home: const RoleSelectionScreen(),
    );
  }
}
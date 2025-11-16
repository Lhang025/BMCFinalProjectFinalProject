import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:ecommerce_app/screens/auth_wrapper.dart';
import 'package:ecommerce_app/providers/cart_provider.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:firebase_auth/firebase_auth.dart';

// --- APP COLOR PALETTE (Haircare Marketplace Theme) ---
const Color kDeepCharcoal = Color(0xFF333333); // Dark text/icons color
const Color kEmeraldGreen = Color(0xFF006D5B); // Main "natural" primary green
const Color kPaleGold = Color(0xFFE5D5B8); // Lighter accent/secondary gold/beige
const Color kCleanWhite = Color(0xFFFFFFFF); // Clean white background
// --- END OF COLOR PALETTE ---

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    ChangeNotifierProvider(
      create: (context) => CartProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'eCommerce App',

      // --- COMPLETE GLOBAL THEME ---
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: kEmeraldGreen, // Changed from kBrown
          brightness: Brightness.light,
          primary: kEmeraldGreen, // Changed from kBrown
          onPrimary: kCleanWhite, // Changed from Colors.white
          secondary: kPaleGold, // Changed from kLightBrown
          background: kCleanWhite, // Changed from kOffWhite
        ),
        useMaterial3: true,
        scaffoldBackgroundColor: kCleanWhite, // Changed from kOffWhite
        textTheme: GoogleFonts.robotoTextTheme(
          Theme.of(context).textTheme,
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kEmeraldGreen, // Changed from kBrown
            foregroundColor: kCleanWhite, // Changed from Colors.white
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),

        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey[400]!),
          ),
          labelStyle: TextStyle(color: kEmeraldGreen.withOpacity(0.8)), // Changed from kBrown
          focusedBorder: const OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
            borderSide: BorderSide(color: kEmeraldGreen, width: 2.0), // Changed from kBrown
          ),
        ),

        // ✅ Updated for Flutter 3.35+ (CardTheme → CardThemeData)
        cardTheme: const CardThemeData(
          elevation: 1,
          color: kCleanWhite, // Changed from Colors.white (to match new palette)
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(12)),
          ),
          clipBehavior: Clip.antiAlias,
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: kCleanWhite, // Changed from Colors.white
          foregroundColor: kDeepCharcoal, // Changed from kRichBlack
          elevation: 0,
          centerTitle: true,
        ),
      ),
      // --- END OF THEME ---

      home: const AuthWrapper(),
    );
  }
}
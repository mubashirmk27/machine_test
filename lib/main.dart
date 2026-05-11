import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_machinetest/bloc/image_bloc.dart';
import 'package:flutter_machinetest/bloc/image_event.dart';
import 'package:flutter_machinetest/screens/splash_screen.dart';
import 'package:flutter_machinetest/services/image_service.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ImageBloc(ImageService())..add(FetchImages()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Picsum Gallery',

        theme: ThemeData(
          brightness: Brightness.dark,
          useMaterial3: true,

          scaffoldBackgroundColor: Colors.black,
           textTheme: GoogleFonts.poppinsTextTheme(),

          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.black26,
            foregroundColor: Colors.white,
            elevation: 0,
            centerTitle: true,
          ),

          cardColor: const Color(0xFF1E1E1E),

          progressIndicatorTheme:
              const ProgressIndicatorThemeData(
            color: Colors.white,
          ),
        ),

        home: const SplashScreen(),
      ),
    );
  }
}
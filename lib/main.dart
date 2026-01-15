import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/movie_provider.dart';
import 'screens/movie_list_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => MoviesProvider()..loadMovies(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie movies',
      theme: ThemeData(primarySwatch: Colors.deepPurple, useMaterial3: true),
      home: const MovieListScreen(),
    );
  }
}

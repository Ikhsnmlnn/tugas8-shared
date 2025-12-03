import 'package:ihsan/model/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ihsan/model/TemaProvider.dart';
import 'package:ihsan/screen/homepage.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Temaprovider()),
        ChangeNotifierProvider(create: (_) => UserProvider()..loadUsername()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<Temaprovider>(
      builder: (context, value, child) {
        return MaterialApp(
          theme: ThemeData.light(useMaterial3: true),
          darkTheme: ThemeData.dark(useMaterial3: true),
          themeMode: value.TemaMode,
          debugShowCheckedModeBanner: false,
          home: HomePage(),
        );
      },
    );
  }
}

import 'package:bawain_flutter/pages/onboarding_page.dart';
import 'package:flutter/material.dart';
import 'services/notification_service.dart';
import 'package:permission_handler/permission_handler.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await NotificationService.init();
  await Permission.notification.request();
  runApp(const MyApp());
}git --version

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Checklist App',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
      ),

      home: const OnboardingPage(),
    );
  }
}
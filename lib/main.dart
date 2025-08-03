import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:graduation_app/features/auth/view/screen/login_screen.dart';
import 'package:graduation_app/features/home/view/screens/home_screen.dart';
import 'package:graduation_app/features/payment_getWay/core/utils/api_keys.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ApiKeys.initialize();
  Stripe.publishableKey = ApiKeys.stripePublishableKey;
  runApp(const GoTrain());
}

class GoTrain extends StatelessWidget {
  const GoTrain({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: HomeScreen(),
    );
  }
}

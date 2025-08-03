import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiKeys {
  static Future<void> initialize() async {
    await dotenv.load(fileName: ".env");
  }

  static String get stripeSecretKey =>
      dotenv.env['STRIPE_SECRET_KEY'] ?? _throwMissingKey('STRIPE_SECRET_KEY');

  static String get stripePublishableKey =>
      dotenv.env['STRIPE_PUB_KEY'] ?? _throwMissingKey('STRIPE_PUB_KEY');

  static String get paypalClientId =>
      dotenv.env['PAYPAL_CLIENT_ID'] ?? _throwMissingKey('PAYPAL_CLIENT_ID');

  static String get paypalSecretKey =>
      dotenv.env['PAYPAL_SECRET'] ?? _throwMissingKey('PAYPAL_SECRET');

  static Never _throwMissingKey(String key) {
    throw Exception('Missing environment variable: $key');
  }
}

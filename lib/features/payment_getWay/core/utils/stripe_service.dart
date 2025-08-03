import 'package:dio/dio.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:graduation_app/features/payment_getWay/core/utils/api_keys.dart';
import 'package:graduation_app/features/payment_getWay/core/utils/api_service.dart';

import '../../Features/checkout/data/models/payment_intent_inputmodel.dart';
import '../../Features/checkout/data/models/payment_intent_model/payment_intent_model.dart';

class StripeService {
  final ApiService apiService = ApiService();

  // Create Payment Intent >> Stripe
  Future<PaymentIntentModel> createPaymentIntent(
      PaymentIntentInputModel paymentIntentInputModel) async {
    var response = await apiService.post(
      body: paymentIntentInputModel.toJson(),
      contentType: Headers.formUrlEncodedContentType,
      url: 'https://api.stripe.com/v1/payment_intents',
      token: ApiKeys.stripeSecretKey,
    );
    var paymentIntentModel = PaymentIntentModel.fromJson(response.data);
    return paymentIntentModel;
  }
  //Setup Payment sheet

  Future initPaymentSheet({required String paymentIntentClientSecret}) async {
    await Stripe.instance.initPaymentSheet(
      paymentSheetParameters: SetupPaymentSheetParameters(
        paymentIntentClientSecret: paymentIntentClientSecret,
        merchantDisplayName: 'GoTrainTeam',
      ),
    );
  }

  //Display Payment Sheet

  Future displayPaymentSheet() async {
    await Stripe.instance.presentPaymentSheet();
  }

  //Endpoint to use payment
  // for test
  //card => 4242 4242 4242 4242
  //date =>  valid and future date

  Future makePayment(
      {required PaymentIntentInputModel paymentIntentInputModel}) async {
    var paymentIntentModel = await createPaymentIntent(paymentIntentInputModel);
    await initPaymentSheet(
        paymentIntentClientSecret: paymentIntentModel.clientSecret!);
    await displayPaymentSheet();
  }
}

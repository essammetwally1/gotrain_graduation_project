import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_paypal_payment/flutter_paypal_payment.dart';
import 'package:graduation_app/features/payment_getWay/core/utils/api_keys.dart';
//
//email test personal => GoTrainTeam_P@gmail.com
//password => 0123456789

//email test business => GoTrainTeam_Business`@gmail.com
//password => 0123456789
//
class PaypalWebview extends StatelessWidget {
  final String amount;
  const PaypalWebview({
    super.key,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return PaypalCheckoutView(
      // true for test mode
      sandboxMode: true,
      clientId: ApiKeys.paypalClientId,
      secretKey: ApiKeys.paypalSecretKey,

      //order contain
      transactions: [
        {
          "amount": {
            "total": amount,
            "currency": "USD",
            "details": {
              "subtotal": amount,
              "shipping": '0',
              "shipping_discount": 0
            }
          },
          "description": "The payment transaction description.",
          "item_list": {
            // Must be item price === total price
            "items": [
              {
                "name": "Ticket",
                "quantity": 1,
                "price": (1 * int.parse(amount)).toString(),
                "currency": "USD"
              }
            ],
          }
        }
      ],
      note: "Contact us for any questions on your order.",
      onSuccess: (Map params) async {
        log("onSuccess: $params");
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return Container();
            },
          ),
        );
      },
      onError: (error) {
        log("onError: $error");
        SnackBar snackBar = SnackBar(
          content: Text('There is an error'),
        );
        ScaffoldMessenger.of(context).showSnackBar(snackBar);
        Navigator.pop(context);
      },
      onCancel: () {
        // print('cancelled:');
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (context) {
              return Container();
            },
          ),
        );
        // Navigator.pop(context);
      },
    );
  }
}

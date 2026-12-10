import 'dart:convert';
import 'package:http/http.dart' as http;

class PaymobService {
  static const String apiKey = 'ZXlKaGJHY2lPaUpJVXpVeE1pSXNJblI1Y0NJNklrcFhWQ0o5LmV5SmpiR0Z6Y3lJNklrMWxjbU5vWVc1MElpd2ljSEp2Wm1sc1pWOXdheUk2TVRBek56QXpNaXdpYm1GdFpTSTZJakUzTkRZM01qSXlOREF1TmpVMU5EUXlJbjAuU3Nsc0kxSlBzdEs1U2RJODR1TW9Qdlg5NjJRQ3NzNjhKck15ampUNVVEXzhzWGdPVXQyanZjazQtRFlfeVJRWHJseVZNeFRtM2lVdFpBeVBBbGw4VVE='; // استبدلها بمفتاح API الحقيقي بتاعك
  static const String integrationIdCard = '5043312'; // استبدلها برقم التكامل بتاع الدفع بالفيزا/ماستر

  static Future<String?> getPaymentKey({
    required double amount, // جعل السعر بالـ double ليكون دقيق
    required String firstName,
    required String lastName,
    required String email,
    required String phone,
  }) async {
    try {
      // تحويل السعر إلى قروش (ضربه في 100)
      int amountCents = (amount * 100).toInt();

      // 1. Get Auth Token
      final authRes = await http.post(
        Uri.parse('https://accept.paymob.com/api/auth/tokens'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({'api_key': apiKey}),
      );

      final authToken = jsonDecode(authRes.body)['token'];

      // 2. Create Order
      
      final orderRes = await http.post(
        Uri.parse('https://accept.paymob.com/api/ecommerce/orders'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "auth_token": authToken,
          "delivery_needed": false,
          "amount_cents": amountCents.toString(),
          "currency": "EGP",
          "items": [],
        }),
      );

      final orderId = jsonDecode(orderRes.body)['id'];

      // 3. Get Payment Key
      final paymentRes = await http.post(
        Uri.parse('https://accept.paymob.com/api/acceptance/payment_keys'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          "auth_token": authToken,
          "amount_cents": amountCents.toString(),
          "expiration": 3600,
          "order_id": orderId,
          "billing_data": {
            "apartment": "803",
            "email": email,
            "floor": "42",
            "first_name": firstName,
            "street": "Example Street",
            "building": "8028",
            "phone_number": phone,
            "shipping_method": "PKG",
            "postal_code": "01898",
            "city": "Cairo",
            "country": "EG",
            "last_name": lastName,
            "state": "Cairo"
          },
          "currency": "EGP",
          "integration_id": integrationIdCard,
        }),
      );

      return jsonDecode(paymentRes.body)['token'];
    } catch (e) {
      print("Paymob error: $e");
      return null;
    }
  }
}

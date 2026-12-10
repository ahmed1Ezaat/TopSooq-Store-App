import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class VodafoneCashScreen extends StatelessWidget {
  const VodafoneCashScreen({super.key});

  final String vodafoneCashNumber = "01557737221"; // ← رقمك

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("الدفع عبر فودافون كاش"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            /// أيقونة فودافون كاش
            const Icon(Icons.phone_android, size: 80, color: Colors.red),

            const SizedBox(height: 20),

            /// العنوان
            const Text(
              "للدفع عبر فودافون كاش:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            /// رقم فودافون كاش + زر نسخ
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red, width: 1.5),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    vodafoneCashNumber,
                    style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.red),
                  ),
                  IconButton(
                    icon: const Icon(Icons.copy, color: Colors.black54),
                    onPressed: () {
                      Clipboard.setData(ClipboardData(text: vodafoneCashNumber));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text("تم نسخ الرقم إلى الحافظة")),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// تعليمات الدفع
            Text(
              "📌 برجاء إرسال المبلغ على الرقم أعلاه.\n\n"
              "⚠️ مهم: يجب أن يتم التحويل من نفس الرقم الذي ستتواصل به.\n\n"
              "✅ بعد الدفع ابعت سكرين شوت عملية التحويل على واتساب لنفس الرقم:\n"
              "$vodafoneCashNumber",
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),

            const Spacer(),

            /// زر رجوع
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text("رجوع"),
                onPressed: () => Get.back(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

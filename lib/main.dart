import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart' show kIsWeb; 
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import 'app.dart';
import 'data/repositories/authentication/authentication_repository.dart';
import 'firebase_options.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("📩 رسالة جات في الخلفية: ${message.notification?.title}");
}

Future<void> main() async {
  final WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();

  /// -- GetX Local Storage
  await GetStorage.init();

  /// -- Overcome from transparent spaces at the bottom in iOS full Mode
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

  /// -- Await Splash until other items Load
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  /// -- Initialize Firebase & Authentication Repository
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform).then(
    (FirebaseApp value) => Get.put(AuthenticationRepository()),
  );

  /// -- Firebase Messaging إعداد (للموبايل فقط)
  if (!kIsWeb) {
    try {
      // 1. اشترك في topic "allUsers"
      await FirebaseMessaging.instance.subscribeToTopic("allUsers");
      print("✅ تم الاشتراك في topic allUsers");

      // 2. اطلب إذن من المستخدم (مهم للـ iOS)
      FirebaseMessaging messaging = FirebaseMessaging.instance;
      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );
      print('🔔 حالة الإذن: ${settings.authorizationStatus}');

    
      FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

      
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        print("📲 رسالة جديدة: ${message.notification?.title}");
        if (message.notification != null) {
          Get.snackbar(
            message.notification!.title ?? "تنبيه",
            message.notification!.body ?? "",
            snackPosition: SnackPosition.TOP,
            duration: const Duration(seconds: 3),
          );
        }
      });

      // 5. لو المستخدم فتح التطبيق من خلال الإشعار
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        print("➡️ فتح التطبيق من الإشعار: ${message.notification?.title}");
      });
    } catch (e) {
      print("Error initializing Firebase Messaging: $e");
    }
  } else {
    print("⚠️ Firebase Messaging is skipped on Web.");
  }

  /// -- Main App Starts here...
  runApp(const App());
}
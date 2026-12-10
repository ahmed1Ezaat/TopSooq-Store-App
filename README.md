# Top Sooq - Customer Store App

![Top Sooq Logo](assets/logos/ToopSooq.png)

## 📌 Overview
This is the **Customer-facing Mobile/Web Application** for the **Top Sooq** E-commerce ecosystem. It connects directly to the same Firebase backend as the Admin Panel.

## 🚀 Features
- **Authentication:** Secure login/signup with Email, Google, and Facebook.
- **Shopping Experience:** Browse products by categories and brands, search functionality.
- **Cart & Checkout:** Add to cart, manage quantities, and checkout.
- **Push Notifications:** Receive real-time updates on order status (Mobile only).
- **Responsive Design:** Works seamlessly on Android, iOS, and Web.

## 🛠️ Tech Stack
- **Framework:** Flutter
- **Backend:** Firebase (Auth, Firestore, Storage, Messaging)
- **State Management:** GetX
- **Payment Integration:** Paymob / PayPal APIs

## 💡 Customizations & Fixes
- **Complete Rebranding:** Updated UI colors to match the orange theme, implemented the custom `Top Sooq` logo, and changed the app name to `TopSOOQ`.
- **Web Compatibility:** Disabled Firebase Messaging on Web using `kIsWeb` to prevent `UnimplementedError` crashes, ensuring a smooth web experience.
- **Google Sign-In Fix:** Resolved authentication failures by registering the SHA-1 fingerprint in Firebase Console.

## ⚙️ How to Run
1. Run `flutter pub get`.
2. Ensure `google-services.json` is placed in `android/app/`.
3. Run `flutter run`.

## 📞 Contact
- **Developer:** Ahmed Ezzat
- **LinkedIn:** [Ahmed Ezzat](https://www.linkedin.com/in/ahmed-ezzat-981ba323b)
- **GitHub:** [ahmed1Ezaat](https://github.com/ahmed1Ezaat)
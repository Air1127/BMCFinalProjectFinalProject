# 💻 Tejano PC Components Store

## 🎨 Theme

The app is themed for a Laptop & PC Components store.

### Colors
- Beige: `#F5E9D4` (backgrounds, splash, icon background)
- Brown: `#8B5E3C` (primary accents, app bar, buttons)
- White: `#FFFFFF` (cards, surfaces)

### Typography
- Headings: Playfair Display
- Body: Lato

## 🖼️ Logo, Splash, and Icons
- Logo path: `assets/images/logo.png`
- Splash configured in `pubspec.yaml` under `flutter_native_splash`.
- Launcher icons configured under `flutter_launcher_icons` for Android/iOS/Web/Windows.

After placing the logo file, run:
```
flutter pub get
dart run flutter_native_splash:create
dart run flutter_launcher_icons:main
```

## 🧹 Clear Products
To start fresh, open the Admin Panel and tap:
```
Clear All Products
```
This deletes all docs in the `products` collection.

## 🧩 Add Sample PC Components
From the Admin Panel, tap:
```
Add Sample PC Components
```
This seeds products like CPUs, GPUs, RAM, SSDs, PSUs, cases, coolers, and mice.

## 🧭 Screens
- Home: Streams `products` from Firestore and displays as a grid of product cards.
- Product Detail: Shows image, price, description, and add-to-cart.
- Cart & Checkout: Subtotal + VAT (12%), payment confirmation flow, places an order document.
- Order History: Shows all orders by the logged-in user.
- Admin Panel: Manage orders, user chats, add sample components, upload new product, and clear all products.
- Notifications: Order status updates via Firestore notifications.

## 🚀 Next Steps
1. Place your logo at `assets/images/logo.png` and regenerate splash/icons (see above).
2. Use Admin Panel to clear and seed demo components.
3. Add your real products (name, description, price, image URL) in the Admin Panel form.
4. Adjust theme in `lib/main.dart` if needed.
5. Build and run on device or web:
   - `flutter run -d chrome` for quick test
   - Android: install Android SDK, then `flutter run -d <device>`

Enjoy your Tejano PC Components store! 🧰🛒

 

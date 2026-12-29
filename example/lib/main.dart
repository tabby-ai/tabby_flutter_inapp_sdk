import 'package:material_ui/material_ui.dart';
import 'package:tabby_flutter/pages/api_key.dart';
import 'package:tabby_flutter/pages/chechout_page.dart';
import 'package:tabby_flutter/pages/home_page.dart';
import 'package:tabby_flutter/pages/new_session.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tabby Flutter SDK Demo',
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      supportedLocales: const [Locale('en'), Locale('ar')],
      locale: const Locale('en'), // Use it for check Arabic locale
      theme: ThemeData(primarySwatch: Colors.green),
      home: const ApiKeyPage(),
      routes: {
        '/home': (context) => const HomePage(),
        '/new_session': (context) => const NewSession(),
        '/checkout': (context) => const CheckoutPage(),
      },
    );
  }
}

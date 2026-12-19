import 'dart:async';
import 'package:flutter/material.dart';

const kBlack = Color(0xFF0A0A0F);
const kGold = Color(0xFFD4AF37);
const kBlue = Color(0xFF1B3FA0);
const kSilver = Color(0xFFC8C8D0);
const kCard = Color(0xFF14141C);
const kLine = Color(0xFF3A3A48);

void main() => runApp(const XceptionalApp());

class XceptionalApp extends StatelessWidget {
  const XceptionalApp({super.key});

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: c),
        );
    return MaterialApp(
      title: 'Xceptional Wears',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: kBlack,
        colorScheme: const ColorScheme.dark(
          primary: kGold,
          secondary: kBlue,
          surface: kCard,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: kCard,
          labelStyle: const TextStyle(color: kSilver),
          border: border(kLine),
          enabledBorder: border(kLine),
          focusedBorder: border(kGold),
          errorBorder: border(Colors.redAccent),
          focusedErrorBorder: border(Colors.redAccent),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

class Logo extends StatelessWidget {
  final double size;
  const Logo({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(size * 0.08),
      child: Image.asset(
        'assets/images/logo.jpg',
        width: size,
        height: size,
        fit: BoxFit.contain,
      ),
    );
  }
}

class GoldButton extends StatelessWidget {
  final String label;
  final VoidCallback onPressed;
  final bool outlined;
  const GoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.outlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final shape =
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(12));
    if (outlined) {
      return OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          minimumSize: const Size.fromHeight(52),
          foregroundColor: kGold,
          side: const BorderSide(color: kGold),
          shape: shape,
        ),
        child: Text(label,
            style: const TextStyle(fontSize: 16, letterSpacing: 1)),
      );
    }
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        backgroundColor: kGold,
        foregroundColor: kBlack,
        shape: shape,
      ),
      child: Text(label,
          style: const TextStyle(
              fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1)),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) setState(() => _opacity = 1);
    });
    _timer = Timer(const Duration(milliseconds: 2800), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: Center(
        child: AnimatedOpacity(
          opacity: _opacity,
          duration: const Duration(milliseconds: 1500),
          child: Logo(size: w * 0.8),
        ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              Logo(size: w * 0.7),
              const SizedBox(height: 20),
              const Text(
                'XCEPTIONAL WEARS',
                style: TextStyle(
                  color: kSilver,
                  fontSize: 22,
                  letterSpacing: 4,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'WEAR THE EXCEPTIONAL!',
                style: TextStyle(
                  color: kGold,
                  fontSize: 14,
                  letterSpacing: 3,
                  fontStyle: FontStyle.italic,
                ),
              ),
              const SizedBox(height: 36),
              GoldButton(
                label: 'LOG IN',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                ),
              ),
              const SizedBox(height: 14),
              GoldButton(
                label: 'CREATE ACCOUNT',
                outlined: true,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const RegisterScreen()),
                ),
              ),
              const SizedBox(height: 10),
              TextButton(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const HomeShell()),
                ),
                child: const Text('Preview the app',
                    style: TextStyle(color: kSilver)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _comingSoon(BuildContext context, String what) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('$what is not connected yet. It arrives in Stage 6 (backend).'),
    ),
  );
}

String? _required(String? v, String name) =>
    (v == null || v.trim().isEmpty) ? 'Enter your $name' : null;

String? _email(String? v) {
  if (v == null || v.trim().isEmpty) return 'Enter your email';
  final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
  return ok ? null : 'Enter a valid email';
}

String? _password(String? v) {
  if (v == null || v.isEmpty) return 'Enter a password';
  return v.length < 8 ? 'Use at least 8 characters' : null;
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _emailCtl = TextEditingController();
  final _passCtl = TextEditingController();
  bool _hide = true;

  @override
  void dispose() {
    _emailCtl.dispose();
    _passCtl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: kBlack),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(child: Logo(size: 140)),
                const SizedBox(height: 24),
                const Text('Welcome back',
                    style: TextStyle(
                        color: kGold,
                        fontSize: 26,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _emailCtl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: _email,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _passCtl,
                  obscureText: _hide,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    suffixIcon: IconButton(
                      icon: Icon(
                          _hide ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => _hide = !_hide),
                    ),
                  ),
                  validator: _password,
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => _comingSoon(context, 'Password recovery'),
                    child: const Text('Forgot password?',
                        style: TextStyle(color: kSilver)),
                  ),
                ),
                const SizedBox(height: 8),
                GoldButton(
                  label: 'LOG IN',
                  onPressed: () {
                    if (_form.currentState!.validate()) {
                      _comingSoon(context, 'Login');
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const RegisterScreen()),
                  ),
                  child: const Text('New here? Create an account',
                      style: TextStyle(color: kGold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});
  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _form = GlobalKey<FormState>();
  final _nameCtl = TextEditingController();
  final _phoneCtl = TextEditingController();
  final _emailCtl = TextEditingController();
  final _passCtl = TextEditingController();
  final _pass2Ctl = TextEditingController();
  bool _hide = true;

  @override
  void dispose() {
    _nameCtl.dispose();
    _phoneCtl.dispose();
    _emailCtl.dispose();
    _passCtl.dispose();
    _pass2Ctl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: kBlack),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _form,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Create your account',
                    style: TextStyle(
                        color: kGold,
                        fontSize: 26,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 24),
                TextFormField(
                  controller: _nameCtl,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(labelText: 'Full name'),
                  validator: (v) => _required(v, 'full name'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _phoneCtl,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: 'Phone (with country code)',
                    hintText: '+234...',
                  ),
                  validator: (v) => _required(v, 'phone number'),
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _emailCtl,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(labelText: 'Email'),
                  validator: _email,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _passCtl,
                  obscureText: _hide,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    suffixIcon: IconButton(
                      icon: Icon(
                          _hide ? Icons.visibility : Icons.visibility_off),
                      onPressed: () => setState(() => _hide = !_hide),
                    ),
                  ),
                  validator: _password,
                ),
                const SizedBox(height: 14),
                TextFormField(
                  controller: _pass2Ctl,
                  obscureText: _hide,
                  decoration:
                      const InputDecoration(labelText: 'Confirm password'),
                  validator: (v) =>
                      v != _passCtl.text ? 'Passwords do not match' : null,
                ),
                const SizedBox(height: 24),
                GoldButton(
                  label: 'CREATE ACCOUNT',
                  onPressed: () {
                    if (_form.currentState!.validate()) {
                      _comingSoon(context, 'Registration');
                    }
                  },
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.of(context).pushReplacement(
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                  ),
                  child: const Text('Already have an account? Log in',
                      style: TextStyle(color: kGold)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const HomePage(),
      const PlaceholderPage(title: 'Shop', note: 'Catalogue arrives in Stage 3.'),
      const PlaceholderPage(title: 'Cart', note: 'Cart arrives in Stage 4.'),
      const PlaceholderPage(
          title: 'Profile', note: 'Profiles arrive in Stage 2 and 6.'),
    ];
    return Scaffold(
      body: SafeArea(child: pages[_index]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        backgroundColor: kCard,
        selectedItemColor: kGold,
        unselectedItemColor: kSilver,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.checkroom), label: 'Shop'),
          BottomNavigationBarItem(
              icon: Icon(Icons.shopping_bag), label: 'Cart'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text('XCEPTIONAL WEARS',
            style: TextStyle(
                color: kSilver,
                fontSize: 20,
                letterSpacing: 3,
                fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        const Text('WEAR THE EXCEPTIONAL!',
            style: TextStyle(color: kGold, letterSpacing: 2, fontSize: 12)),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: kCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: kGold),
          ),
          child: const Text(
            'Stage 1 complete: brand design and screens. '
            'Products, accounts and orders are added in the next stages.',
            style: TextStyle(color: kSilver, height: 1.4),
          ),
        ),
      ],
    );
  }
}

class PlaceholderPage extends StatelessWidget {
  final String title;
  final String note;
  const PlaceholderPage({super.key, required this.title, required this.note});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title,
              style: const TextStyle(
                  color: kGold, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(note, style: const TextStyle(color: kSilver)),
        ],
      ),
    );
  }
}


import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/ui/utils/app_colors.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  static const String name = 'SignUpScreen';

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _emailTEcontroller = TextEditingController();
  final TextEditingController _firstNameTEcontroller = TextEditingController();
  final TextEditingController _lastNameTEcontroller = TextEditingController();
  final TextEditingController _mobileTEcontroller = TextEditingController();
  final TextEditingController _passwordTEcontroller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              child: Column(
                key: _formKey,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        SizedBox(height: 80),
                        Text('Join With Us', style: textTheme.titleLarge),
                        SizedBox(height: 24),
                        TextFormField(
                          controller: _emailTEcontroller,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(hintText: 'Email'),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _firstNameTEcontroller,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(hintText: 'First Name'),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _lastNameTEcontroller,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(hintText: 'Last Name'),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _mobileTEcontroller,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(hintText: 'Mobile'),
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _passwordTEcontroller,
                          obscureText: true,
                          decoration: InputDecoration(hintText: 'Password'),
                        ),
                        SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: () {},
                          child: Icon(Icons.arrow_circle_right_outlined),
                        ),
                        SizedBox(height: 48),
                        _buildSignInSection(),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSignInSection() {
    return RichText(
      text: TextSpan(
        text: "Already have an account? ",
        style: TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.w600,
        ),
        children: [
          TextSpan(
            text: 'Sign in',
            style: TextStyle(color: AppColors.themeColors),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.pop(context);
              },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailTEcontroller.dispose();
    _firstNameTEcontroller.dispose();
    _lastNameTEcontroller.dispose();
    _mobileTEcontroller.dispose();
    _passwordTEcontroller.dispose();
    super.dispose();
  }
}

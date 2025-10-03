import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:task_manager/ui/controllers/sign_in_controller.dart';
import 'package:task_manager/ui/screens/forgot_password_verify_email_screen.dart';
import 'package:task_manager/ui/screens/main_bottom_nav_screen.dart';
import 'package:task_manager/ui/screens/sign_up_screen.dart';
import 'package:task_manager/ui/utils/app_colors.dart';
import 'package:task_manager/ui/widgets/center_circular_progress_indicator.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';
import 'package:task_manager/ui/widgets/snack_bar_message.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  static const String name = 'SignInScreen';

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _emailTEcontroller = TextEditingController();
  final TextEditingController _passwordTEcontroller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final SignInController _signInController = Get.find<SignInController>();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: ScreenBackground(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Column(
                      children: [
                        SizedBox(height: 80),
                        Text('Get Started With', style: textTheme.titleLarge),
                        SizedBox(height: 24),
                        TextFormField(
                          controller: _emailTEcontroller,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(hintText: 'Email'),
                          validator: (String? value){
                            if(value?.trim().isEmpty ?? true){
                              return 'Enter your email address';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _passwordTEcontroller,
                          obscureText: true,
                          decoration: InputDecoration(hintText: 'Password'),
                          validator: (String? value){
                            if(value?.trim().isEmpty ?? true){
                              return 'Enter your password';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 24),
                        GetBuilder<SignInController>(
                          builder: (controller) {
                            return Visibility(
                              visible: controller.inProgress == false,
                              replacement: CenterCircularProgressIndicator(),
                              child: ElevatedButton(
                                onPressed: _onTapSignInButton,
                                child: Icon(Icons.arrow_circle_right_outlined),
                              ),
                            );
                          }
                        ),
                        SizedBox(height: 48),
                        TextButton(
                          onPressed: () {
                            Navigator.pushNamed(context, ForgotPasswordVerifyEmailScreen.name);
                          },
                          child: Text('Forgot Password?'),
                        ),
                        _buildSignUpSection(),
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

  void _onTapSignInButton(){
  if (_formKey.currentState!.validate()){
    _signIn();
    }
  }

  Future<void> _signIn() async {
    final bool isSuccess = await _signInController.signIn(
      _emailTEcontroller.text.trim(),
      _passwordTEcontroller.text.trim(),);
    if (isSuccess){
      Navigator.pushReplacementNamed(context, MainBottomNavScreen.name);
    } else {
        showSnackBarMessage(context, _signInController.errorMessage!);
      }
    }


  Widget _buildSignUpSection() {
    return RichText(
      text: TextSpan(
        text: "Don't have an account? ",
        style: TextStyle(
          color: Colors.black54,
          fontWeight: FontWeight.w600,
        ),
        children: [
          TextSpan(
            text: 'Sign up',
            style: TextStyle(color: AppColors.themeColors),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.pushNamed(context, SignUpScreen.name);
              },
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _emailTEcontroller.dispose();
    _passwordTEcontroller.dispose();
    super.dispose();
  }
}

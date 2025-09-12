import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:task_manager/data/services/network_caller.dart';
import 'package:task_manager/ui/utils/app_colors.dart';
import 'package:task_manager/ui/widgets/center_circular_progress_indicator.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';
import 'package:task_manager/ui/widgets/snack_bar_message.dart';
import '../../data/utils/urls.dart';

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
  bool _signUpInprogress = false;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme
        .of(context)
        .textTheme;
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
                        Text('Join With Us', style: textTheme.titleLarge),
                        SizedBox(height: 24),
                        TextFormField(
                          controller: _emailTEcontroller,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(hintText: 'Email'),
                          validator: (String? value) {
                            if (value
                                ?.trim()
                                .isEmpty ?? true) {
                              return 'Enter your emanil';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _firstNameTEcontroller,
                          decoration: InputDecoration(hintText: 'First Name'),
                          validator: (String? value) {
                            if (value
                                ?.trim()
                                .isEmpty ?? true) {
                              return 'Enter your first name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _lastNameTEcontroller,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(hintText: 'Last Name'),
                          validator: (String? value) {
                            if (value
                                ?.trim()
                                .isEmpty ?? true) {
                              return 'Enter your last name';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _mobileTEcontroller,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(hintText: 'Mobile'),
                          validator: (String? value) {
                            if (value
                                ?.trim()
                                .isEmpty ?? true) {
                              return 'Enter your contact number';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 8),
                        TextFormField(
                          controller: _passwordTEcontroller,
                          obscureText: true,
                          decoration: InputDecoration(hintText: 'Password'),
                          validator: (String? value) {
                            if (value?.trim().isEmpty ?? true) {
                              return 'Enter your password';
                            }
                            if(value!.length < 6){
                              return 'Enter a password more than 6 letter';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 24),
                        Visibility(
                          visible: _signUpInprogress == false,
                          replacement: CenterCircularProgressIndicator(),
                          child: ElevatedButton(
                            onPressed: _onTapSignUpButton,
                            child: Icon(Icons.arrow_circle_right_outlined),
                          ),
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

  void _onTapSignUpButton() {
    if (_formKey.currentState!.validate()) {
      _registerUser();
    }
  }

  Future<void> _registerUser() async {
    _signUpInprogress = true;
    setState(() {});

    Map<String, dynamic> requestBody = {
      "email": _emailTEcontroller.text.trim(),
      "firstName": _firstNameTEcontroller.text.trim(),
      "lastName": _lastNameTEcontroller.text.trim(),
      "mobile": _mobileTEcontroller.text.trim(),
      "password": _passwordTEcontroller.text,
      "photo": ""
    };

    final NetworkResponse response = await NetworkCaller.postRequest(
        url: Urls.registrationUrl, body: requestBody);
    _signUpInprogress = false;
    setState(() {});

    if (response.isSuccess) {
      _clearTextFields();
      showSnackBarMessage(context,'New user registration succesful');
    } else {
      showSnackBarMessage(context, response.errorMessage);
    }
  }

  void _clearTextFields(){
    _firstNameTEcontroller.clear();
    _lastNameTEcontroller.clear();
    _mobileTEcontroller.clear();
    _emailTEcontroller.clear();
    _passwordTEcontroller.clear();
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

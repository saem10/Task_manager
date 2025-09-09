import 'package:flutter/material.dart';
import 'package:task_manager/ui/widgets/screen_background.dart';
import 'package:task_manager/ui/widgets/tm_app_bar.dart';

class UpdateProfileScreen extends StatefulWidget {
  const UpdateProfileScreen({super.key});

  static const String name = '/update-profile-screen';

  @override
  State<UpdateProfileScreen> createState() => _UpdateProfileScreenState();
}

class _UpdateProfileScreenState extends State<UpdateProfileScreen> {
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
      appBar: TMAppBar(fromUpdateProfile: true),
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
                        Text('Update Profile', style: textTheme.titleLarge),
                        SizedBox(height: 24),
                        _buildPhotoPicker(),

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

  Widget _buildPhotoPicker() {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Container(
            height: 50,
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.blueGrey,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8),
                bottomLeft: Radius.circular(8),
              ),
            ),
            alignment: Alignment.center,
            child: Text(
              'Photo',
              style: TextStyle(color: Colors.white),
            ),
          ),
          SizedBox(width: 8),
          Text('No item selected', maxLines: 1),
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

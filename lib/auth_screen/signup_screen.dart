import 'package:ecomm_app/auth_screen/login_screen.dart';
import 'package:ecomm_app/consts/consts.dart';
import 'package:ecomm_app/widget_common/applogo_widget.dart';
import 'package:ecomm_app/widget_common/bg_widget.dart';
import 'package:ecomm_app/widget_common/custom_textfield.dart';
import 'package:ecomm_app/widget_common/our_button.dart';
import 'package:get/get.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {

  bool? isCheck = false;

  @override
  Widget build(BuildContext context) {
    return bgWidget(
      childacc: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(
          child: Column(
            children: [
              (context.screenHeight * 0.1).heightBox,
              appLogoWidget(),
              10.heightBox,
              "Join the $appname".text.fontFamily(bold).white.size(18).make(),
              10.heightBox,
              Column(
                children: [
                  customTextField(hint: nameHint, title: name),
                  customTextField(hint: emailHint, title: email),
                  customTextField(hint: passwordHint, title: password),
                  customTextField(hint: passwordHint, title: retypePassword),
                  10.heightBox,
                  Row(
                    children: [
                      Checkbox(
                        checkColor: redColor,
                        value: isCheck,
                        onChanged: (newValue) {
                          setState(() {
                            isCheck = newValue;
                          });
                        },
                      ),
                      10.widthBox,
                      Expanded(
                        child: RichText(
                          text: const TextSpan(
                            children: [
                              TextSpan(
                                text: "I agree to the ",
                                style: TextStyle(
                                  fontFamily: bold,
                                  color: fontGrey,
                                ),
                              ),
                              TextSpan(
                                text: termsAndCon,
                                style: TextStyle(
                                  fontFamily: bold,
                                  color: redColor,
                                ),
                              ),
                              TextSpan(
                                text: " & ",
                                style: TextStyle(
                                  fontFamily: bold,
                                  color: fontGrey,
                                ),
                              ),
                              TextSpan(
                                text: privacy,
                                style: TextStyle(
                                  fontFamily: bold,
                                  color: redColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  10.heightBox,
                  ourButton(
                    color: isCheck == true ? redColor : darkFontGrey,
                    title: signup,
                    textColor: whiteColor,
                    onPress: () {},
                  ).box.width(context.screenWidth - 50).make(),
                  10.heightBox,
                  "Already have an account?"
                      .text
                      .color(fontGrey)
                      .make(),
                  TextButton(
                    onPressed: () {
                      // Navigate to login screen
                      Get.to(() => const LoginScreen());
                    },
                    child: "Log in".text.color(redColor).make(),
                  ),
                ],
              )
                  .box
                  .white
                  .rounded
                  .padding(const EdgeInsets.all(16))
                  .width(context.screenWidth - 70)
                  .shadowSm
                  .make(),
            ],
          ),
        ),
      ),
    );
  }
}


// import 'package:ecomm_app/consts/consts.dart';
// import 'package:ecomm_app/widget_common/applogo_widget.dart';
// import 'package:ecomm_app/widget_common/bg_widget.dart';
// import 'package:ecomm_app/widget_common/custom_textfield.dart';
// import 'package:ecomm_app/widget_common/our_button.dart';
// import 'package:flutter/material.dart';

// class SignupScreen extends StatelessWidget {
//   const SignupScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return bgWidget(childacc: Scaffold(
//       resizeToAvoidBottomInset: false,
//       body: Center(
//         child: Column(children: [
//           (context.screenHeight*0.1).heightBox,
//           appLogoWidget(),
//           10.heightBox,
//           "Join the $appname".text.fontFamily(bold).white.size(18).make(),
//           10.heightBox,
//           Column(
//             children: [
//               customTextField(hint: nameHint, title: name),
//               customTextField(hint: emailHint, title: email),
//               customTextField(hint: passwordHint, title: password),
//               customTextField(hint: passwordHint, title: retypePassword),
//               Align(
//                 alignment: Alignment.centerRight,
//                 child: TextButton(
//                   onPressed: () {}, child: forgetPass.text.make())),
//                   5.heightBox,
//                   ourButton(
//                     color: redColor,
//                     title: login,
//                     textColor: whiteColor,
//                     onPress: () {})
//                     .box.width(context.screenWidth - 50).make(),
//                     5.heightBox,
//                     createNewAccount.text.color(fontGrey).make(),
//                     5.heightBox,
//                     ourButton(
//                       color: lightgolden,
//                       title: signup,
//                       textColor: redColor,
//                       onPress: () {})
//                       .box.width(context.screenWidth - 50).make(),
//                       10.heightBox,
//                       loginWith.text.color(fontGrey).make(),
//                       5.heightBox,
//                       Row(
//                        children: [
//                         Checkbox (
//                             checkColor: redColor,
//                             value: false,
//                             onChanged: (newValue) {}),
//                             10.widthBox,
//                             Expended(
//                             RichText(
//                                 text: const TextSpan(children: [
//                                     TextSpan(
//                                         text: "I agree to the ",
//                                         style: TextStyle(
//                                             fontFamily: bold,
//                                             color: fontGrey,
//                                         )),
//                                         TextSpan(
//                                             text: termsAndCon,
//                                             style: TextStyle(
//                                                 fontFamily: bold,
//                                                 color: redColor,
//                                             )),
//                                             TextSpan(
//                                             text: "&",
//                                             style: TextStyle(
//                                                 fontFamily: bold,
//                                                 color: fontGrey,
//                                             )),
//                                             TextSpan(
//                                             text: privacy,
//                                             style: TextStyle(
//                                                 fontFamily: bold,
//                                                 color: redColor,
//                                             )),

//                                 ])))
//                        ],
//                       )
//               ],
//           )
//           .box
//           .white
//           .rounded
//           .padding(const EdgeInsets.all(16))
//           .width(context.screenWidth - 70)
//           .shadowSm
//           .make()
//         ],)),
//     ));
//   }
// }


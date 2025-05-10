import 'package:ecomm_app/consts/colors.dart';
import 'package:ecomm_app/consts/consts.dart';
import 'package:ecomm_app/consts/list.dart';
import 'package:ecomm_app/consts/strings.dart';
import 'package:ecomm_app/views/home_screen/components/feature_button.dart';
import 'package:ecomm_app/widget_common/home_button.dart';
import 'package:flutter/material.dart';
import 'package:velocity_x/velocity_x.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
     padding: const EdgeInsets.all(12),
     color: lightGrey,
     width: context.screenWidth,
     height: context.screenHeight,
     child: SafeArea(child: Column(
      children: [
        Container(
          alignment: Alignment.center,
          height: 60,
          color: lightGrey,
          child: TextFormField(
            decoration: const InputDecoration(
              suffixIcon: Icon(Icons.search),
              filled: true,
              fillColor: whiteColor,
              hintText: searchAnything,
              hintStyle: TextStyle(color: textfieldGrey)
            ),
          ),
        ),
        10.heightBox,
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
          child :Column(
            children: [
              VxSwiper.builder(
            aspectRatio: 16/9,
            autoPlay: true,
            height: 150,
            enlargeCenterPage: true,
            itemCount: sliderList.length,
            itemBuilder: (context, index) {
              return Image.asset(
                sliderList[index],
                fit: BoxFit.fill,
              )
              .box
              .rounded
              .clip(Clip.antiAlias)
              .margin(const EdgeInsets.symmetric(horizontal: 8))
              .make();
            }),
            10.heightBox,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(2, (index) => homeButton(
                width: context.screenWidth * 0.4,
                height: context.screenHeight * 0.15,
                icon: index == 0 ? icTodaysDeal : icFlashDeal,
                title: index == 0 ? todayDeal : flashSale,
              )),
            ),
            10.heightBox,
            VxSwiper.builder(
            aspectRatio: 16/9,
            autoPlay: true,
            height: 150,
            enlargeCenterPage: true,
            itemCount: secondsliderList.length,
            itemBuilder: (context, index) {
              return Image.asset(
                secondsliderList[index],
                fit: BoxFit.fill,
              )
              .box
              .rounded
              .clip(Clip.antiAlias)
              .margin(const EdgeInsets.symmetric(horizontal: 8))
              .make();
            }),
            10.heightBox,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(3, (index) => homeButton(
                width: context.screenWidth / 3.5,
                height: context.screenHeight * 0.15,
                icon: index == 0 ? icTopCategories : index == 1 ? icBrands : icTopSeller,
                title: index == 0 ? topCategories : index == 1 ? brand : topSeller,
              )),
            ),
            10.heightBox,
            Align(
              alignment: Alignment.centerLeft,
              child: featuredCategories.text
              .color(darkFontGrey)
              .size(18)
              .fontFamily(semibold)
              .make()
            ),
            20.heightBox,
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: List.generate(3, (index) => Column(
                  children: [
                    featureButton(
                      icon: featureImage1[index],
                      title: featureTitle1[index],
                    ),
                    10.heightBox,
                    featureButton(
                      icon: featureImage2[index], 
                      title: featureTitle2[index],
                    ),
                  ],
                )).toList(),
              ),
            )
            ],
          )),
        )
      ],
     ))
    );
  }
}
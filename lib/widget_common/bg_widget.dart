import 'package:ecomm_app/consts/consts.dart';

Widget bgWidget({Widget? childacc}) {
    return Container (
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(imgBackground), fit: BoxFit.fill)),
                child: childacc,
    );
}
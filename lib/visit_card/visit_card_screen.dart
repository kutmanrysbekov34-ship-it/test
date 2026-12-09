import 'package:flutter/material.dart';

import 'contact_card_widget.dart';

class VisitCardScreen extends StatelessWidget {
  const VisitCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff056c5c),
      appBar: AppBar(
        backgroundColor: //жогорку панелдин түсү.
            Colors.white,
        elevation: 0, //жогорку панелдин көлөмүн (көлөмү) көтөрүү же түшүрүү үчүн колдонулат.
        centerTitle: true, //жогорку панелдеги аталышты (title) борборго жайгаштыруу үчүн колдонулат.
        title: //жогорку панелдин баш аты.
        const Text(
          "Тапшырма 4",
          style: // бул тексттин сырткы көрүнүшүн (өлчөмүн, калыңдыгын, түсүн) жөндөөчү параметр.
          TextStyle(
            //тексттин кооздоочу касиеттерин (түсүн, өлчөмүн, калыңдыгын) ичине чогулткан кутуча (класс).
            fontSize: 24, // тамганын көлөмүн чоңойтот же кичирейтет.
            fontWeight: //тамганы калың (жоон) же ичке кылат.
                FontWeight.w600, //тамганын калыңдыгынын деңгээли
            color: //
            Color(
              0xff056c5c,
            ),
          ),

          //тамганын тусу
        ),
      ),
      body: //экрандын негизги бөлүгү.
      Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            const CircleAvatar(
              radius: 70,
              backgroundImage: // сүрөттүн фону (фондук сүрөтү) көрсөтүлөт.
              AssetImage(
                "assets/visit_card/images/kamchy.heic",
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "Kamchybek Tashiev",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontFamily: "Pacifico",
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              "General ",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w400,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
            Container(
              margin: const EdgeInsets.only(top: 6, bottom: 24),
              height: 1.5,
              width: 220,
              color: Colors.white,
            ),
            const ContactCardWidget(
              icon: Icons.phone_outlined,
              text: "0 704 999 999",
            ),
            const SizedBox(height: 20),
            const ContactCardWidget(
              icon: Icons.mail_outlined,
              text: "kamchybektashiev1968@gmail.com",
            ),
            const SizedBox(height: 20),
            const ContactCardWidget(
              icon: Icons.location_on_outlined,
              text: "Бишкек, Кыргызстан",
            ),

            const SizedBox(height: 16),
            const Text(
              "Күч — биримдикте, ынтымакта бололу! - Камчыбек Ташиев",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';

class WallpaperCarousel extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return CarouselSlider(
      disableGesture: true,
      items: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.0),
              image: DecorationImage(
                image: AssetImage('assets/carousel/carousel_1.png'),
                fit: BoxFit.fill,
              ),
            ),
          ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            image: DecorationImage(
              image: AssetImage('assets/carousel/carousel_2.png'),
              fit: BoxFit.fill,
            ),
          ),
        ),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.0),
            image: DecorationImage(
              image: AssetImage('assets/carousel/carousel_3.png'),
              fit: BoxFit.fill,
            ),
          ),
        ),
      ],
      options: CarouselOptions(
        scrollPhysics: NeverScrollableScrollPhysics(),
        enlargeStrategy: CenterPageEnlargeStrategy.scale,
        height: 890,
        viewportFraction: 1,
        autoPlayInterval: const Duration(seconds: 3),
        autoPlay: true,
      ),
    );
  }
}

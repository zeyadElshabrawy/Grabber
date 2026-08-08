import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class ProductItem extends StatelessWidget {
  const ProductItem({
    super.key,
    required this.imageName,
    required this.name,
    required this.rate,
    required this.rateCount,
    required this.price,
    required this.onTap,
    required this.icon,
  });
  final String imageName;
  final String name;
  final String rate;
  final String rateCount;
  final String price;
  final Function()? onTap;
  final Widget icon;
  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                width: 150,
                height: 140,
                padding: EdgeInsets.all(10),
                child: Image.asset(imageName),
              ),
              
                 Positioned(
                   right: 5,
                  bottom: 6,
                  child :GestureDetector(
                onTap: onTap,
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: Colors.white,
                    child: icon,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SvgPicture.asset('assets/images/icon/star.svg'),
                    SizedBox(width: 4),
                    Text('$rate ($rateCount)'),
                  ],
                ),
                Text(price),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

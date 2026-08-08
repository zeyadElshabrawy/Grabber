import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fruit/card.dart';
import 'package:fruit/cart.dart';
import 'package:fruit/colors.dart';
import 'package:fruit/model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> sliderList = [
    'assets/images/slider/Slider1.png',
    'assets/images/slider/Slider2.png',
    'assets/images/slider/Slider3.png',
  ];
  List<CategoryModel> categoryList = [
    CategoryModel(
      name: 'beverages',
      image: 'assets/images/category/beverages.png',
    ),
    CategoryModel(name: 'fruits', image: 'assets/images/category/fruits.png'),
    CategoryModel(name: 'laundry', image: 'assets/images/category/laundry.png'),
    CategoryModel(name: 'milk', image: 'assets/images/category/milk.png'),
  ];
  List<ProductModel> fruit = [
    ProductModel(
      name: 'Banana',
      image: 'assets/images/fruit/banana.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
    ProductModel(
      name: 'pabber',
      image: 'assets/images/fruit/baber.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
    ProductModel(
      name: 'orange',
      image: 'assets/images/fruit/orange.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
    ProductModel(
      name: 'egg',
      image: 'assets/images/category/milk.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
    ProductModel(
      name: 'egg',
      image: 'assets/images/category/fruits.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
    ProductModel(
      name: 'egg',
      image: 'assets/images/category/fruits.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
  ];

  List<ProductModel> laundry = [
    ProductModel(
      name: 'laundry',
      image: 'assets/images/laundry/laundry.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
    ProductModel(
      name: 'laundry',
      image: 'assets/images/laundry/laundry2.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
    ProductModel(
      name: 'laundry',
      image: 'assets/images/laundry/laundry3.png',
      price: '3.99',
      rate: '3.5',
      rateCount: '122',
    ),
  ];

  List basketList = [];
  // ignore: non_constant_identifier_names, avoid_types_as_parameter_names, strict_top_level_inference
  void toggleSelection(ProductModel) {
    setState(() {
      if (basketList.contains(ProductModel)) {
        basketList.remove(ProductModel);
      } else {
        basketList.add(ProductModel);
      }
    });
  }

  // ignore: non_constant_identifier_names, avoid_types_as_parameter_names, strict_top_level_inference
  bool isSelected(ProductModel) => basketList.contains(ProductModel);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              SvgPicture.asset(
                "assets/images/icon/motorcycle.svg",
                // width: 24,
                // height: 24,
              ),
              SizedBox(width: 8),
              Text('62 Hopper street..'),
              SizedBox(width: 8),
              Icon(Icons.keyboard_arrow_down_rounded),
              SizedBox(width: 8),
              Spacer(),
              SvgPicture.asset(
                'assets/images/icon/basket.svg',
                // width: 24,
                // height: 24,
              ),
            ],
          ),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // ---------slider
              SizedBox(height: 20),
              CarouselSlider.builder(
                itemCount: sliderList.length,
                options: CarouselOptions(
                  enlargeCenterPage: true,
                  autoPlay: true,
                  autoPlayAnimationDuration: Duration(seconds: 1),
                ),
                itemBuilder:
                    (BuildContext context, int itemIndex, int pageViewIndex) =>
                        Image.asset(sliderList[itemIndex]),
              ),
              // ---------slider
              //
              //
              //
              //
              //
              //
              // --------category
              SizedBox(height: 20),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(categoryList.length, (index) {
                    return Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Container(
                            height: 75,
                            width: 75,
                            decoration: BoxDecoration(
                              color: Colors.grey[200],
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Image.asset(
                              categoryList[index].image,
                              width: 70,
                              height: 70,
                            ),
                          ),

                          Text(categoryList[index].name),
                        ],
                      ),
                    );
                  }),
                ),
              ),
              SizedBox(height: 20),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Text(
                      'Fruits',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'See All',
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: List.generate(fruit.length, (index) {
                      final item = fruit[index];
                      return ProductItem(
                        imageName: item.image,
                        name: item.name,
                        rateCount: item.rateCount,
                        rate: item.rate,
                        price: item.price,
                        onTap: () => toggleSelection(item),
                        icon: isSelected(item)
                            ? Icon(Icons.remove)
                            : Icon(Icons.add),
                      );
                    }),
                  ),
                ),
              ),
              SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15.0),
                child: Row(
                  children: [
                    Text(
                      'laundry',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: Text(
                        'See All',
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    children: List.generate(laundry.length, (index) {
                      final item = laundry[index];
                      return ProductItem(
                        imageName: item.image,
                        name: item.name,
                        rateCount: item.rateCount,
                        rate: item.rate,
                        price: item.price,
                        onTap: () => toggleSelection(item),
                        icon: isSelected(item)
                            ? Icon(Icons.remove)
                            : Icon(Icons.add),
                      );
                    }),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                
                child: Container(
                  width: double.infinity,
                  height: 70,
                  decoration: BoxDecoration(
                    color: AppColors.primaryColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: basketList.length,
                          itemBuilder: (context, index) {
                            // ignore: sized_box_for_whitespace
                            return Padding(
                              padding: const EdgeInsets.only(left: 4.0),
                              child: Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Colors.white,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(basketList[index].image),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      Container(width: 2, height: 40, color: Colors.white),
                      SizedBox(width: 5),
                      Row(
                        children: [
                          TextButton(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => CartPage(
          cartItems: List<ProductModel>.from(basketList),
        ),
      ),
    );
  },
  child: Text(
    'View Basket',
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: Colors.white,
    ),
  ),
),
                          // Text(
                          //   'View Basket',
                          //   style: TextStyle(
                          //     fontSize: 18,
                          //     fontWeight: FontWeight.bold,
                          //     color: Colors.white,
                          //   ),
                          // ),

                          SizedBox(width: 5),
                          Badge(
                            label: Text(
                              basketList.length.toString(),
                              style: TextStyle(fontSize: 13),
                            ),
                            child: SvgPicture.asset(
                              'assets/images/icon/basket.svg',
                              // ignore: deprecated_member_use
                              color: Colors.white,
                            ),
                          ),
                        ],
                        
                      ),
                      SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}

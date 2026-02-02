class OnBoard {
  final String image;
  final String title;
  final String description;

  OnBoard({
    required this.image,
    required this.title,
    required this.description,
  });
}

List<OnBoard> onboards = [
  OnBoard(
    image: 'assets/onboard_1.png',
    title: 'Fast Delivery',
    description: 'Get your food delivered to your doorstep in no time',
  ),
  OnBoard(
    image: 'assets/onboard_2.png',
    title: 'Delicious Food',
    description: 'Enjoy a variety of delicious food options',
  ),
  OnBoard(
    image: 'assets/onboard_3.png',
    title: 'Easy Ordering',
    description: 'Order your food with just a few taps',
  ),
];

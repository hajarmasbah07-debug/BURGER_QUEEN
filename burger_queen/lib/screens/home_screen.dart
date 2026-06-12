import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.local_offer_outlined),
        title: const Text('Burger Queen'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 12),
            child: Icon(Icons.person_outline),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildRestaurantSection(),
            _buildPromoSection(),
            _buildBurgerSection(),
            _buildAccompagnementSection(),
            _buildDrinkSection(),
            _buildDessertSection(),
          ],
        ),
      ),
    );
  }

  // ============ RESTAURANT ============
  Widget _buildRestaurantSection() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  Icon(Icons.location_on, color: Colors.red),
                  SizedBox(width: 6),
                  Text('Mon restaurant le plus proche',
                      style: TextStyle(fontWeight: FontWeight.w600)),
                ]),
                Text('4 kms', style: TextStyle(color: Colors.grey)),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
              label: const Text('Commander',
                  style: TextStyle(color: Colors.white)),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFE91E8C),
                minimumSize: const Size(double.infinity, 44),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============ PROMO ============
  Widget _buildPromoSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text('En ce moment',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Image.asset(
              'assets/images/layer-burger.jpg',
              width: double.infinity,
              height: 220,
              fit: BoxFit.cover,
            ),
            Container(
              width: double.infinity,
              color: const Color(0xFFE91E8C).withOpacity(0.7),
              padding: const EdgeInsets.symmetric(vertical: 6),
              child: const Center(
                child: Text(
                  'Venez personnaliser votre Burger',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  // ============ BURGERS ============
  Widget _buildBurgerSection() {
    final List<Map<String, String>> burgers = [
      {'name': 'Twins', 'desc': 'Le burger des jumeaux qui font la paire', 'image': 'assets/images/twins.jpg'},
      {'name': 'Big Queen', 'desc': 'Pour celles qui portent la couronne', 'image': 'assets/images/big-queen.jpg'},
      {'name': 'Egg Bacon', 'desc': 'Le burger des lèves tôt', 'image': 'assets/images/egg-bacon-burger.jpg'},
      {'name': 'Prince', 'desc': 'Le préféré des futurs rois', 'image': 'assets/images/prince.jpg'},
      {'name': 'Cheese', 'desc': 'Le classique pour les fans de fromage', 'image': 'assets/images/cheese.jpg'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text('Chaud devant',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text('Le meilleur de nos burgers à portée de clic',
              style: TextStyle(color: Colors.grey, fontSize: 13)),
        ),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: burgers.length,
            itemBuilder: (context, index) {
              final burger = burgers[index];
              return Container(
                width: 160,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(burger['image']!,
                          height: 120, width: 160, fit: BoxFit.cover),
                    ),
                    const SizedBox(height: 6),
                    Text(burger['name']!,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(burger['desc']!,
                        style: const TextStyle(
                            fontSize: 11,
                            fontStyle: FontStyle.italic,
                            color: Color(0xFFE91E8C))),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ============ ACCOMPAGNEMENTS ============
  Widget _buildAccompagnementSection() {
    final items = [
      {'name': 'Frites classique', 'image': 'assets/images/fries.jpg'},
      {'name': 'Frites de patate douce', 'image': 'assets/images/patate-douce.jpg'},
      {'name': 'Poutine', 'image': 'assets/images/poutine.jpg'},
      {'name': 'Potatoes', 'image': 'assets/images/potatoes.jpg'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Text('Les accompagnements',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ),
        ...items.map((item) => Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: const Color(0xFFFCE4EC),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(item['image']!,
                        width: 60, height: 60, fit: BoxFit.cover),
                  ),
                  const SizedBox(width: 16),
                  Text(item['name']!,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFE91E8C))),
                ],
              ),
            )),
      ],
    );
  }

  // ============ BOISSONS ============
  Widget _buildDrinkSection() {
    final drinks = [
      {'name': 'Le classique', 'image': 'assets/images/classic-cola.jpg'},
      {'name': 'Eau gazeuse', 'image': 'assets/images/sparkling.jpg'},
      {'name': 'À l\'orange', 'image': 'assets/images/orange-soda.jpg'},
      {'name': 'Goût fraise', 'image': 'assets/images/strawberry-soda.jpg'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Text('Une petite soif ?',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE91E8C))),
        ),
        SizedBox(
          height: 130,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: drinks.length,
            itemBuilder: (context, index) {
              final drink = drinks[index];
              return Container(
                width: 110,
                margin: const EdgeInsets.only(right: 8),
                child: Stack(
                  alignment: Alignment.topCenter,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.asset(drink['image']!,
                          height: 130, width: 110, fit: BoxFit.cover),
                    ),
                    Container(
                      width: 110,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE91E8C).withOpacity(0.85),
                        borderRadius: const BorderRadius.only(
                            topLeft: Radius.circular(10),
                            topRight: Radius.circular(10)),
                      ),
                      child: Text(drink['name']!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ============ DESSERTS ============
  Widget _buildDessertSection() {
    final desserts = [
      {'name': 'Glace Oreo', 'image': 'assets/images/oreo-ice.jpg'},
      {'name': 'Crêpe fraise', 'image': 'assets/images/strawberry-waffle.jpg'},
      {'name': 'Donut', 'image': 'assets/images/donut.jpg'},
      {'name': 'Cupcake', 'image': 'assets/images/cupcake.jpg'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.fromLTRB(16, 20, 16, 8),
          child: Text('Pour finir une petite touche sucrée',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFE91E8C))),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: desserts.length,
            itemBuilder: (context, index) {
              final dessert = desserts[index];
              return Stack(
                alignment: Alignment.bottomLeft,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(dessert['image']!,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE91E8C).withOpacity(0.85),
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(10)),
                    ),
                    child: Text(dessert['name']!,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              );
            },
          ),
        ),
        const SizedBox(height: 30),
      ],
    );
  }
}
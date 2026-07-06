import 'package:flutter/material.dart';

// ===============================================================
// КОНСТАНТЫ ПРОЕКТА
// ===============================================================
const double cardRadius = 16;
const double imageHeight = 120;
const double paddingSize = 12;
const Color priceColor = Colors.greenAccent; 
const Color categoryColor = Colors.blueAccent;
const Color bgColor = Color(0xFF0F172A); // Глубокий темный фон

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String selectedCategory = "Все";
  int cartCount = 0;

  // Список товаров с уникальными пастельными градиентами и полем "isFavorite"
  final List<Map<String, dynamic>> products = [
    // --- ОБУВЬ ---
    {
      "image": "https://images.unsplash.com/photo-1549298916-b41d501d3772?w=400&q=80",
      "title": "Кроссовки Nike Air Jordan",
      "price": 150.0,
      "oldPrice": 200.0,
      "category": "Обувь",
      "rating": 5,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFFFEED9), Color(0xFFFAEAFF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1539185441755-769473a23570?w=400&q=80",
      "title": "Кроссовки Adidas Samba",
      "price": 110.0,
      "oldPrice": 110.0,
      "category": "Обувь",
      "rating": 5,
      "sale": false,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFE3F2FD), Color(0xFFE0F7FA)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1600185365483-26d7a4cc7519?w=400&q=80",
      "title": "Кроссовки New Balance 574",
      "price": 120.0,
      "oldPrice": 140.0,
      "category": "Обувь",
      "rating": 4,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFFFF3E0), Color(0xFFFBE9E7)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.pexels.com/photos/292999/pexels-photo-292999.jpeg?auto=compress&cs=tinysrgb&w=400", // Новая стабильная ссылка на кожаные туфли
      "title": "Классические кожаные ботинки",
      "price": 130.0,
      "oldPrice": 180.0,
      "category": "Обувь",
      "rating": 4,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFEFEBE9), Color(0xFFD7CCC8)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1608256246200-53e635b5b65f?w=400&q=80",
      "title": "Зимние кожаные ботинки",
      "price": 145.0,
      "oldPrice": 145.0,
      "category": "Обувь",
      "rating": 5,
      "sale": false,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFECEFF1), Color(0xFFCFD8DC)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1614252235316-8c857d38b5f4?w=400&q=80",
      "title": "Замшевые лоферы",
      "price": 95.0,
      "oldPrice": 120.0,
      "category": "Обувь",
      "rating": 5,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFF1F8E9), Color(0xFFDCEDC8)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },

    // --- АКСЕССУАРЫ ---
    {
      "image": "https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=400&q=80",
      "title": "Leather Bag",
      "price": 85.0,
      "oldPrice": 85.0,
      "category": "Аксессуары",
      "rating": 5,
      "sale": false,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFF3E5F5), Color(0xFFE1BEE7)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&q=80",
      "title": "Стильныйё рюкзак Urban",
      "price": 70.0,
      "oldPrice": 70.0,
      "category": "Аксессуары",
      "rating": 4,
      "sale": false,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFE8EAF6), Color(0xFFC5CAE9)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=400&q=80",
      "title": "Очки солнцезащитные",
      "price": 60.0,
      "oldPrice": 95.0,
      "category": "Аксессуары",
      "rating": 5,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFFFFDE7), Color(0xFFFFF9C4)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1576871337632-b9aef4c17ab9?w=400&q=80",
      "title": "Зимняя шапка",
      "price": 25.0,
      "oldPrice": 25.0,
      "category": "Аксессуары",
      "rating": 4,
      "sale": false,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFE0F2F1), Color(0xFFB2DFDB)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },

    // --- ГАДЖЕТЫ ---
    {
      "image": "https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400&q=80",
      "title": "Headphones",
      "price": 210.0,
      "oldPrice": 320.0,
      "category": "Гаджеты",
      "rating": 3,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFE0F7FA), Color(0xFFB2EBF2)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1508685096489-7aacd43bd3b1?w=400&q=80",
      "title": "Smart Watch",
      "price": 150.0,
      "oldPrice": 150.0,
      "category": "Гаджеты",
      "rating": 2,
      "sale": false,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFFCE4EC), Color(0xFFF8BBD0)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=400&q=80",
      "title": "Bluetooth Колонка",
      "price": 55.0,
      "oldPrice": 80.0,
      "category": "Гаджеты",
      "rating": 5,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFE8F5E9), Color(0xFFC8E6C9)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1581244277943-fe4a9c777189?w=400&q=80",
      "title": "Набор инструментов универсальный",
      "price": 65.0,
      "oldPrice": 90.0,
      "category": "Гаджеты",
      "rating": 5,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFFFF3E0), Color(0xFFFFE0B2)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },

    // --- ЭЛЕКТРОНИКА ---
    {
      "image": "https://images.unsplash.com/photo-1527443224154-c4a3942d3acf?w=400&q=80",
      "title": "Монитор 4K",
      "price": 390.0,
      "oldPrice": 490.0,
      "category": "Электроника",
      "rating": 5,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFEBF5FB), Color(0xFFD4E6F1)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=400&q=80",
      "title": "Механическая клавиатура",
      "price": 125.0,
      "oldPrice": 125.0,
      "category": "Электроника",
      "rating": 5,
      "sale": false,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFF4ECF7), Color(0xFFE8DAEF)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
    {
      "image": "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400&q=80",
      "title": "Смартфон",
      "price": 799.0,
      "oldPrice": 999.0,
      "category": "Электроника",
      "rating": 4,
      "sale": true,
      "isInCart": false,
      "isFavorite": false,
      "gradient": const LinearGradient(
        colors: [Color(0xFFEAECEE), Color(0xFFD5D8DC)],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
      ),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final categories = ["Все", "Обувь", "Аксессуары", "Гаджеты", "Электроника"];

    final filteredProducts = selectedCategory == "Все"
        ? products
        : products.where((p) => p["category"] == selectedCategory).toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bgColor, 
      ),
      home: Scaffold(
        appBar: AnimatedGradientAppBar(
          title: "Магазин Товаров",
          cartCount: cartCount,
        ),
        body: Column(
          children: [
            // Панель категорий
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: categories.map((cat) {
                  final isSelected = selectedCategory == cat;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(
                        cat, 
                        style: TextStyle(color: isSelected ? Colors.white : Colors.white70),
                      ),
                      selected: isSelected,
                      selectedColor: Colors.blueAccent.withOpacity(0.4),
                      backgroundColor: Colors.white.withOpacity(0.05),
                      onSelected: (bool selected) {
                        setState(() {
                          selectedCategory = cat;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
            
            // Список товаров
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  physics: const BouncingScrollPhysics(),
                  itemCount: filteredProducts.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,       
                    crossAxisSpacing: 14,    
                    mainAxisSpacing: 16,     
                    mainAxisExtent: 385, 
                  ),
                  itemBuilder: (context, index) {
                    final prod = filteredProducts[index];
                    return ProductCard(
                      image: prod["image"],
                      title: prod["title"],
                      price: prod["price"],
                      oldPrice: prod["oldPrice"],
                      category: prod["category"],
                      rating: prod["rating"],
                      sale: prod["sale"],
                      isInCart: prod["isInCart"],
                      isFavorite: prod["isFavorite"],
                      gradient: prod["gradient"],
                      onCartPressed: () {
                        setState(() {
                          prod["isInCart"] = !prod["isInCart"];
                          if (prod["isInCart"]) {
                            cartCount++;
                          } else {
                            cartCount--;
                          }
                        });
                      },
                      onFavoritePressed: () {
                        setState(() {
                          prod["isFavorite"] = !prod["isFavorite"];
                        });
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ===============================================================
// КОМПОНЕНТ ПЕРЕЛИВАЮЩЕЙСЯ ВЕРХНЕЙ ПАНЕЛИ
// ===============================================================
class AnimatedGradientAppBar extends StatefulWidget implements PreferredSizeWidget {
  final String title;
  final int cartCount;

  const AnimatedGradientAppBar({
    Key? key,
    required this.title,
    required this.cartCount,
  }) : super(key: key);

  @override
  State<AnimatedGradientAppBar> createState() => _AnimatedGradientAppBarState();

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

class _AnimatedGradientAppBarState extends State<AnimatedGradientAppBar>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 6),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return AppBar(
          title: Text(
            widget.title,
            style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          elevation: 0,
          flexibleSpace: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: const [
                  Color(0xFF00F2FE), 
                  Color(0xFF4FACFE), 
                  Color(0xFF000000), 
                  Color(0xFFF355DA), 
                ],
                begin: Alignment(-2.0 + _controller.value * 2.0, -1.0),
                end: Alignment(1.0 + _controller.value * 2.0, 1.0),
              ),
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0, top: 8.0),
              child: Badge(
                label: Text('${widget.cartCount}', style: const TextStyle(color: Colors.black)),
                backgroundColor: Colors.white,
                isLabelVisible: widget.cartCount > 0,
                child: const Icon(Icons.shopping_cart, size: 28, color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }
}

// ===============================================================
// АНИМИРОВАННАЯ КНОПКА «В ИЗБРАННОЕ» (PULSE EFFECT)
// ===============================================================
class FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final VoidCallback onPressed;

  const FavoriteButton({
    Key? key,
    required this.isFavorite,
    required this.onPressed,
  }) : super(key: key);

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    // Анимация упругого «прыжка» кнопки (нажатие увеличивает её, затем возвращает)
    _scaleAnimation = TweenSequence<double>([
      TweenSequenceItem(tween: Tween<double>(begin: 1.0, end: 1.25), weight: 50),
      TweenSequenceItem(tween: Tween<double>(begin: 1.25, end: 1.0), weight: 50),
    ]).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    _controller.forward(from: 0.0); // Запуск анимации с начала
    widget.onPressed();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: OutlinedButton.icon(
        onPressed: _handleTap,
        style: OutlinedButton.styleFrom(
          // Плавное изменение цвета рамки и текста в зависимости от статуса
          side: BorderSide(
            color: widget.isFavorite ? Colors.pinkAccent : Colors.black26,
            width: widget.isFavorite ? 1.5 : 1.0,
          ),
          foregroundColor: widget.isFavorite ? Colors.pinkAccent : Colors.black87,
          backgroundColor: widget.isFavorite ? Colors.pink.withOpacity(0.05) : Colors.transparent,
        ),
        icon: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          transitionBuilder: (Widget child, Animation<double> animation) {
            return ScaleTransition(scale: animation, child: child);
          },
          child: Icon(
            widget.isFavorite ? Icons.favorite : Icons.favorite_border,
            key: ValueKey<bool>(widget.isFavorite),
            size: 18,
            color: widget.isFavorite ? Colors.pinkAccent : Colors.black54,
          ),
        ),
        label: Text(widget.isFavorite ? "В избранном" : "В избранное"),
      ),
    );
  }
}

// ===============================================================
// ВИДЖЕТ КАРТОЧКИ ТОВАРА
// ===============================================================
class ProductCard extends StatelessWidget {
  final String image;
  final String title;
  final double price;
  final double oldPrice;
  final bool sale;
  final String category; 
  final int rating;      
  final bool isInCart;
  final bool isFavorite; // Добавили поле
  final LinearGradient gradient; 
  final VoidCallback onCartPressed;
  final VoidCallback onFavoritePressed; // Добавили колбэк

  const ProductCard({
    Key? key,
    required this.image,
    required this.title,
    required this.price,
    required this.oldPrice,
    required this.category,
    required this.rating,
    required this.isInCart,
    required this.isFavorite,
    required this.gradient,
    required this.onCartPressed,
    required this.onFavoritePressed,
    this.sale = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int discountPercent = 0;
    if (sale && oldPrice > price) {
      discountPercent = (((oldPrice - price) / oldPrice) * 100).round();
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 4),
      padding: const EdgeInsets.all(paddingSize), 
      decoration: BoxDecoration(
        gradient: gradient, 
        borderRadius: BorderRadius.circular(cardRadius), 
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3), 
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start, 
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network( 
                  image,
                  height: imageHeight, 
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    height: imageHeight,
                    color: Colors.grey[300],
                    child: const Center(child: Icon(Icons.image_not_supported, color: Colors.grey)),
                  ),
                ),
              ),
              if (sale && discountPercent > 0)
                Positioned(
                  top: 8,
                  left: 8,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.redAccent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      "-$discountPercent%",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.black87),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Text(
                "\$${price.toStringAsFixed(0)}",
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.green, 
                  fontWeight: FontWeight.bold,
                ),
              ),
              if (sale && discountPercent > 0) ...[
                const SizedBox(width: 8),
                Text(
                  "\$${oldPrice.toStringAsFixed(0)}",
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.black45,
                    decoration: TextDecoration.lineThrough,
                  ),
                ),
              ]
            ],
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: categoryColor.withOpacity(0.85),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              category,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                index < rating ? Icons.star : Icons.star_border,
                size: 16,
                color: Colors.orange,
              );
            }),
          ),
          const Spacer(), 
          SizedBox(
            width: double.infinity, 
            child: ElevatedButton.icon(
              onPressed: onCartPressed,
              style: ElevatedButton.styleFrom(
                backgroundColor: isInCart ? Colors.green[700] : const Color(0xFF1E293B),
                foregroundColor: Colors.white,
                elevation: 0,
              ),
              icon: Icon(isInCart ? Icons.done : Icons.add_shopping_cart, size: 18),
              label: Text(isInCart ? 'В корзине' : 'Купить'),
            ),
          ),
          const SizedBox(height: 6), 
          // Используем наш новый анимированный виджет кнопки
          SizedBox(
            width: double.infinity, 
            child: FavoriteButton(
              isFavorite: isFavorite,
              onPressed: onFavoritePressed,
            ),
          ),
        ],
      ),
    );
  }
}
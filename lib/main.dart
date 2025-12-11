import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';


void main() async {
  

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'متجر المكملات المتطور',
      theme: ThemeData(
        primarySwatch: Colors.deepOrange,
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepOrange,
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          bodyLarge: TextStyle(color: Colors.white),
          bodyMedium: TextStyle(color: Colors.white),
          bodySmall: TextStyle(color: Colors.white),
        ),
      ),
      home: const LoginPage(),
    );
  }
}

///////////////////////////////
/// صفحة تسجيل الدخول
///////////////////////////////
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // بيانات تجريبية
  final List<Map<String, String>> users = [
    {"email": "test@test.com", "password": "123456"},
  ];

  void login() {
    String email = emailController.text.trim();
    String password = passwordController.text;

    bool userFound = users.any(
      (u) => u["email"] == email && u["password"] == password,
    );

    if (userFound) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ البريد أو كلمة المرور غير صحيحة")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final inputDecoration = InputDecoration(
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.white),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.deepOrange),
      ),
      labelStyle: const TextStyle(color: Colors.white),
      prefixIconColor: Colors.deepOrange,
    );

    return Scaffold(
      appBar: AppBar(title: const Text("تسجيل الدخول")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              style: const TextStyle(color: Colors.white),
              decoration: inputDecoration.copyWith(
                labelText: "البريد الإلكتروني",
                prefixIcon: const Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: inputDecoration.copyWith(
                labelText: "كلمة المرور",
                prefixIcon: const Icon(Icons.lock),
              ),

            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: login,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("تسجيل الدخول"),
              ),
            ),
            const Divider(color: Colors.deepOrange, thickness: 1.5, height: 25),
            TextButton(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RegisterPage()),
              ),
              child: const Text(
                "إنشاء حساب جديد",
                style: TextStyle(color: Colors.deepOrange),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

///////////////////////////////
/// صفحة إنشاء حساب
///////////////////////////////
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  _RegisterPageState createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  void register() {
    String email = emailController.text.trim();
    String password = passwordController.text;

    if (email.isNotEmpty && password.isNotEmpty) {
      Navigator.pop(context);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("✅ تم إنشاء الحساب بنجاح")));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("❌ الرجاء إدخال جميع البيانات")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final inputDecoration = InputDecoration(
      enabledBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.white),
      ),
      focusedBorder: const UnderlineInputBorder(
        borderSide: BorderSide(color: Colors.deepOrange),
      ),
      labelStyle: const TextStyle(color: Colors.white),
      prefixIconColor: Colors.deepOrange,
    );

    return Scaffold(
      appBar: AppBar(title: const Text("إنشاء حساب جديد")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: emailController,
              style: const TextStyle(color: Colors.white),
              decoration: inputDecoration.copyWith(
                labelText: "البريد الإلكتروني",
                prefixIcon: const Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: passwordController,
              obscureText: true,
              style: const TextStyle(color: Colors.white),
              decoration: inputDecoration.copyWith(
                labelText: "كلمة المرور",
                prefixIcon: const Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: register,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: const Text("إنشاء حساب"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

///////////////////////////////
/// الصفحة الرئيسية
///////////////////////////////
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // قائمة المنتجات مع وصف قصير
  final List<Map<String, dynamic>> products = [
    {
      "name": "بروتين واي جولد",
      "price": 55.0,
      "image": "assets/images/photo-1647532198387-d28b32575986.avif",
      "description": "بروتين عالي الجودة لتعزيز العضلات",
      "quantity": 1,
      "favorite": false,
      "rating": 4.5,
    },
    {
      "name": "كرياتين مونوهيدرات",
      "price": 25.0,
      "image": "assets/images/photo-1579722821273-0f6c7d44362f.avif",
      "description": "لزيادة القوة والطاقة أثناء التمرين",
      "quantity": 1,
      "favorite": false,
      "rating": 4.0,
    },
    {
      "name": "فيتامينات متعددة",
      "price": 15.0,
      "image": "assets/images/k49E52nhdzc3N9lc03mYURFX4xIqL9uuN1LbP4Tj.jpg",
      "description": "مزيج من الفيتامينات الأساسية للصحة العامة",
      "quantity": 1,
      "favorite": false,
      "rating": 4.2,
    },
    {
      "name": "بروتين إضافي",
      "price": 40.0,
      "image": "assets/images/photo-1647532198387-d28b32575986.avif",
      "description": "زيادة الطاقة بعد التمرين",
      "quantity": 1,
      "favorite": false,
      "rating": 3.8,
    },
  ];

  final List<Map<String, dynamic>> cartItems = [];

  final List<String> carouselImages = [
    "assets/images/photo-1579722821273-0f6c7d44362f.avif",
    "assets/images/k49E52nhdzc3N9lc03mYURFX4xIqL9uuN1LbP4Tj.jpg",
    "assets/images/pngtree-barbell-and-jar-with-protein-image_15737477.jpg",
    "assets/images/photo-1647532198387-d28b32575986.avif",
  ];

  void showCart() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.black,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SizedBox(
              height: MediaQuery.of(context).size.height * 0.75,
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "🛒 سلة المشتريات",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                        ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            foregroundColor: Colors.white,
                          ),
                          onPressed: () {
                            setState(() => cartItems.clear());
                            Navigator.pop(context);
                          },
                          icon: const Icon(Icons.delete),
                          label: const Text("حذف الكل"),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: cartItems.isEmpty
                        ? const Center(
                            child: Text(
                              "السلة فارغة",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                              ),
                            ),
                          )
                        : ListView.separated(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            itemCount: cartItems.length,
                            separatorBuilder: (_, __) => const Divider(
                              color: Colors.deepOrange,
                              thickness: 1.2,
                            ),
                            itemBuilder: (context, index) {
                              final p = cartItems[index];
                              return Container(
                                margin: const EdgeInsets.symmetric(vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.grey[900],
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    color: Colors.deepOrange,
                                    width: 1.2,
                                  ),
                                ),
                                child: ListTile(
                                  leading: ClipRRect(
                                    borderRadius: BorderRadius.circular(6),
                                    child: Image.asset(
                                      p["image"],
                                      width: 50,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  title: Text(
                                    p["name"],
                                    style: const TextStyle(color: Colors.white),
                                  ),
                                  subtitle: Text(
                                    "${p["price"]} د.أ × ${p["quantity"]}",
                                    style: const TextStyle(
                                      color: Colors.redAccent,
                                    ),
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.remove,
                                            color: Colors.redAccent),
                                        onPressed: () {
                                          setModalState(() {
                                            if (p["quantity"] > 1) {
                                              p["quantity"]--;
                                            } else {
                                              cartItems.removeAt(index);
                                            }
                                          });
                                        },
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.add,
                                            color: Colors.greenAccent),
                                        onPressed: () {
                                          setModalState(() {
                                            p["quantity"]++;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[850],
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(15),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "💵 المجموع: ${cartItems.fold<double>(0, (s, it) => s + (it['price'] * it['quantity']))} د.أ",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.deepOrange,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: cartItems.isEmpty ? null : () {
                            setState(() => cartItems.clear());
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text("✅ تم إتمام الطلب بنجاح"),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.deepOrange,
                          ),
                          child: const Text("إتمام الطلب"),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final int rows = (products.length / 2).ceil();

    return Scaffold(
      appBar: AppBar(
        title: const Text("🏋 متجر المكملات الغذائية"),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: showCart,
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const UserAccountsDrawerHeader(
              accountName: Text("Ibrahim", style: TextStyle(fontSize: 18)),
              accountEmail: Text("ibrahim@gmail.com"),
              currentAccountPicture: CircleAvatar(
                backgroundImage: AssetImage(
                  "assets/images/WhatsApp Image 2025-09-06 at 16.05.45_8478c7fd.jpg",
                ),
              ),
              decoration: BoxDecoration(color: Colors.deepOrange),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text("الرئيسية"),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.person),
              title: const Text("الملف الشخصي"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ProfilePage()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.favorite),
              title: const Text("المفضلة"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => FavoritesPage(products: products)),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.calculate),
              title: const Text("حاسبة السعرات"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CalorieCalculatorPage()),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text("حول المطور"),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AboutPage()),
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          // Carousel
          Padding(
            padding: const EdgeInsets.only(top: 12.0),
            child: CarouselSlider(
              options: CarouselOptions(
                height: 200,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 3),
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                enlargeCenterPage: true,
                viewportFraction: 0.85,
                aspectRatio: 16 / 9,
              ),
              items: carouselImages.map((item) {
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: AssetImage(item),
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0, horizontal: 12.0),
            child: Divider(color: Colors.deepOrange, thickness: 2),
          ),
          // المنتجات
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: rows,
              separatorBuilder: (context, _) => Container(height: 10),
              itemBuilder: (context, rowIndex) {
                final int leftIndex = rowIndex * 2;
                final int rightIndex = leftIndex + 1;

                Widget left = ProductCard(
                  product: products[leftIndex],
                  onAddToCart: () {
                    setState(() => cartItems.add(Map.from(products[leftIndex])));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("✅ تمت الإضافة إلى السلة"),
                        duration: Duration(seconds: 1),
                      ),
                    );
                  },
                );

                Widget right;
                if (rightIndex < products.length) {
                  right = ProductCard(
                    product: products[rightIndex],
                    onAddToCart: () {
                      setState(() => cartItems.add(Map.from(products[rightIndex])));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("✅ تمت الإضافة إلى السلة"),
                          duration: Duration(seconds: 1),
                        ),
                      );
                    },
                  );
                } else {
                  right = const SizedBox();
                }

                return Row(
                  children: [
                    Expanded(child: left),
                    const SizedBox(width: 12),
                    Expanded(child: right),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}


///////////////////////////////
/// Product Card
///////////////////////////////
class ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final VoidCallback onAddToCart;

  const ProductCard({
    super.key,
    required this.product,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey[900],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.deepOrange, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                child: Image.asset(
                  product["image"],
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                right: 8,
                top: 8,
                child: GestureDetector(
                  onTap: () {
                    product["favorite"] = !(product["favorite"] ?? false);
                    (context as Element).markNeedsBuild();
                  },
                  child: Icon(
                    product["favorite"] == true ? Icons.favorite : Icons.favorite_border,
                    color: Colors.redAccent,
                    size: 28,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              product["name"],
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              "${product["price"]} د.أ",
              style: const TextStyle(color: Colors.deepOrange, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: onAddToCart,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
              child: const Center(child: Text("أضف للسلة")),
            ),
          ),
        ],
      ),
    );
  }
}

///////////////////////////////
/// صفحة المفضلة
///////////////////////////////
class FavoritesPage extends StatelessWidget {
  final List<Map<String, dynamic>> products;

  const FavoritesPage({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final favoriteProducts = products.where((p) => p["favorite"] == true).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("المفضلة")),
      body: favoriteProducts.isEmpty
          ? const Center(
              child: Text("لا توجد منتجات مفضلة بعد", style: TextStyle(color: Colors.white)),
            )
          : ListView.builder(
              itemCount: favoriteProducts.length,
              itemBuilder: (context, index) {
                final product = favoriteProducts[index];
                return ListTile(
                  leading: Image.asset(product["image"], width: 50, fit: BoxFit.cover),
                  title: Text(product["name"], style: const TextStyle(color: Colors.white)),
                  subtitle: Text("${product["price"]} د.أ", style: const TextStyle(color: Colors.deepOrange)),
                );
              },
            ),
    );
  }
}

///////////////////////////////
/// صفحة حاسبة السعرات
///////////////////////////////
class CalorieCalculatorPage extends StatefulWidget {
  const CalorieCalculatorPage({super.key});

  @override
  _CalorieCalculatorPageState createState() => _CalorieCalculatorPageState();
}

class _CalorieCalculatorPageState extends State<CalorieCalculatorPage> {
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  String gender = "male";
  String result = "";

  void calculateCalories() {
    double weight = double.tryParse(weightController.text) ?? 0;
    double height = double.tryParse(heightController.text) ?? 0;
    int age = int.tryParse(ageController.text) ?? 0;

    double bmr = 0;
    if (gender == "male") {
      bmr = 10 * weight + 6.25 * height - 5 * age + 5;
    } else {
      bmr = 10 * weight + 6.25 * height - 5 * age - 161;
    }

    setState(() {
      result = "السعرات اليومية الموصى بها: ${bmr.toStringAsFixed(0)} سعر حراري";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("حاسبة السعرات")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: weightController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "الوزن بالكيلوغرام",
                labelStyle: TextStyle(color: Colors.white),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.deepOrange)),
              ),
            ),
            TextField(
              controller: heightController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "الطول بالسنتيمتر",
                labelStyle: TextStyle(color: Colors.white),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.deepOrange)),
              ),
            ),
            TextField(
              controller: ageController,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: const InputDecoration(
                labelText: "العمر",
                labelStyle: TextStyle(color: Colors.white),
                enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.white)),
                focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Colors.deepOrange)),
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ListTile(
                    title: const Text("ذكر", style: TextStyle(color: Colors.white)),
                    leading: Radio<String>(
                      value: "male",
                      groupValue: gender,
                      onChanged: (value) => setState(() => gender = value!),
                      activeColor: Colors.deepOrange,
                    ),
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: const Text("أنثى", style: TextStyle(color: Colors.white)),
                    leading: Radio<String>(
                      value: "female",
                      groupValue: gender,
                      onChanged: (value) => setState(() => gender = value!),
                      activeColor: Colors.deepOrange,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: calculateCalories,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.deepOrange),
              child: const Text("احسب"),
            ),
            const SizedBox(height: 20),
            Text(result, style: const TextStyle(color: Colors.white, fontSize: 18)),
          ],
        ),
      ),
    );
  }
}

///////////////////////////////
/// صفحة الملف الشخصي
///////////////////////////////
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("👤 الملف الشخصي")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.deepOrange,
                backgroundImage: AssetImage(
                 "assets/images/WhatsApp Image 2025-09-06 at 16.05.45_8478c7fd.jpg",
               ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "👤 الاسم: إبراهيم",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 6),
            Text(
              "🎓 التخصص: علوم الحاسوب",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 6),
            Text(
              "📧 البريد: ibrahim@example.com",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 6),
            Text(
              "📱 المهارات: Flutter, PHP, MySQL, AI, C#, HTML, CSS",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}



///////////////////////////////
/// صفحة حول المطور
///////////////////////////////
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ℹ حول المطور")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Center(
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.deepOrange,
                backgroundImage: AssetImage(
                  "assets/images/WhatsApp Image 2025-09-06 at 16.05.45_8478c7fd.jpg",
                ),
              ),
            ),
            SizedBox(height: 20),
            Text(
              "👤 الاسم: إبراهيم",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 6),
            Text(
              "🎓 التخصص: علوم الحاسوب",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 6),
            Text(
              "📧 البريد: ibrahim@example.com",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height: 6),
            Text(
              "📱 المهارات: Flutter, PHP, MySQL, AI, C#, HTML, CSS",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            SizedBox(height : 7),
            Text(
              " "" AAU "" الجامعة : عمان العربية  "

            )
          ],
        ),
      ),
    );
  }
}
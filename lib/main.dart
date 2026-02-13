import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jah\'Glam',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        primaryColor: Color(0xFFFFB6C1), // Rose clair
      ),
      home: WelcomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ================ PAGE BIENVENI ================
class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFB6C1), Color(0xFFFFF0F5)],
          ),
        ),
        child: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child: Text(
                      'JG',
                      style: TextStyle(
                        color: Color(0xFFFFB6C1),
                        fontWeight: FontWeight.bold,
                        fontSize: 50,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 30),
                Text(
                  'Jah\'Glam',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 5,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'Shine through simplicity',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                SizedBox(height: 50),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Color(0xFFFFB6C1),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage(isLogin: true)),
                      );
                    },
                    child: Text(
                      'KONEKTE',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white,
                      side: BorderSide(color: Colors.white, width: 2),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LoginPage(isLogin: false)),
                      );
                    },
                    child: Text(
                      'KREYE YON KONT',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ================ PAGE KONEKSYON AK KREYASYON KONT ================
class LoginPage extends StatefulWidget {
  final bool isLogin;

  LoginPage({required this.isLogin});

  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nomController = TextEditingController();

  bool isLoading = false;

  Future<void> handleSubmit() async {
    if (_formKey.currentState!.validate()) {
      setState(() => isLoading = true);

      final prefs = await SharedPreferences.getInstance();

      if (widget.isLogin) {
        String? savedEmail = prefs.getString('user_email');
        String? savedPassword = prefs.getString('user_password');

        if (savedEmail == _emailController.text &&
            savedPassword == _passwordController.text) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => HomePage()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Imèl ou modpas pa kòrèk!'),
              backgroundColor: Colors.red,
            ),
          );
        }
      } else {
        await prefs.setString('user_email', _emailController.text);
        await prefs.setString('user_password', _passwordController.text);
        await prefs.setString('user_name', _nomController.text);
        await prefs.setBool('is_logged_in', true);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Kont ou kreye ak sikse !'),
            backgroundColor: Colors.green,
          ),
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => HomePage()),
        );
      }

      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isLogin ? 'KONEKSYON' : 'KREYE KONT'),
        backgroundColor: Color(0xFFFFB6C1),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFB6C1), Color(0xFFFFF0F5)],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: Card(
              elevation: 8,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          color: Color(0xFFFFB6C1),
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Text(
                            'JG',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 30,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),
                      Text(
                        'Jah\'Glam',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFFB6C1),
                        ),
                      ),
                      SizedBox(height: 32),

                      if (!widget.isLogin)
                        TextFormField(
                          controller: _nomController,
                          decoration: InputDecoration(
                            labelText: 'Non ou',
                            prefixIcon: Icon(Icons.person, color: Color(0xFFFFB6C1)),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Tanpri mete non ou';
                            }
                            return null;
                          },
                        ),

                      if (!widget.isLogin) SizedBox(height: 16),

                      TextFormField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          labelText: 'Imèl',
                          prefixIcon: Icon(Icons.email, color: Color(0xFFFFB6C1)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Tanpri mete imèl ou';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 16),

                      TextFormField(
                        controller: _passwordController,
                        decoration: InputDecoration(
                          labelText: 'Modpas',
                          prefixIcon: Icon(Icons.lock, color: Color(0xFFFFB6C1)),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Tanpri mete modpas ou';
                          }
                          return null;
                        },
                      ),

                      SizedBox(height: 24),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFFFB6C1),
                            padding: EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: isLoading ? null : handleSubmit,
                          child: isLoading
                              ? CircularProgressIndicator(color: Colors.white)
                              : Text(
                            widget.isLogin ? 'KONEKTE' : 'KREYE KONT',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ================ PAGE AKEY ================
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _userName = 'Kliyan';

  @override
  void initState() {
    super.initState();
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _userName = prefs.getString('user_name') ?? 'Kliyan';
    });
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => WelcomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Jah\'Glam'),
        backgroundColor: Color(0xFFFFB6C1),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ShoppingListPage()),
              );
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFFFFB6C1)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('Byenvini, $_userName',
                      style: TextStyle(color: Colors.white, fontSize: 20)),
                  SizedBox(height: 8),
                  Text('Shine through simplicity',
                      style: TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Paj akey'),
              onTap: () => setState(() => _selectedIndex = 0),
            ),
            ListTile(
              leading: Icon(Icons.devices),
              title: Text('Elektwonik'),
              onTap: () => setState(() => _selectedIndex = 1),
            ),
            ListTile(
              leading: Icon(Icons.checkroom),
              title: Text('Rad ak Soulye'),
              onTap: () => setState(() => _selectedIndex = 2),
            ),
            ListTile(
              leading: Icon(Icons.brush), // Nouvo kategori Gloss
              title: Text('Gloss & Makijaj'),
              onTap: () => setState(() => _selectedIndex = 3),
            ),
            Divider(),
            ListTile(
              leading: Icon(Icons.logout, color: Colors.red),
              title: Text('Dekonekte'),
              onTap: _logout,
            ),
          ],
        ),
      ),
      body: _getBody(),
    );
  }

  Widget _getBody() {
    switch (_selectedIndex) {
      case 0: return HomeContent(userName: _userName);
      case 1: return ElectronicsCollection();
      case 2: return ClothingCollection();
      case 3: return GlossCollection(); // Nouvo koleksyon
      default: return HomeContent(userName: _userName);
    }
  }
}

// ================ KONTNI AKEY ================
class HomeContent extends StatelessWidget {
  final String userName;
  HomeContent({required this.userName});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('Byenvini, $userName!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          SizedBox(height: 20),
          Text('Chwazi yon kategori nan meni an pou kòmanse achte.'),
        ],
      ),
    );
  }
}

// ================ KOLEKSYON ELEKTWONIK ================
class ElectronicsCollection extends StatelessWidget {
  final List<Map<String, String>> products = [
    {'name': 'Smartphone Samsung', 'image': 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9?w=400', 'price': '15000 HTG'},
    {'name': 'Laptop Dell', 'image': 'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=400', 'price': '25000 HTG'},
    {'name': 'Écouteurs Bluetooth', 'image': 'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=400', 'price': '3500 HTG'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 10, mainAxisSpacing: 10),
      itemCount: products.length,
      itemBuilder: (context, index) => ProductCard(
        name: products[index]['name']!,
        image: products[index]['image']!,
        price: products[index]['price']!,
      ),
    );
  }
}

// ================ KOLEKSYON RAD ================
class ClothingCollection extends StatelessWidget {
  final List<Map<String, String>> products = [
    {'name': 'T-shirt Koton', 'image': 'https://images.unsplash.com/photo-1521572163474-6864f9cf17ab?w=400', 'price': '1500 HTG'},
    {'name': 'Pantalon Jeans', 'image': 'https://images.unsplash.com/photo-1542272604-787c3835535d?w=400', 'price': '3500 HTG'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 10, mainAxisSpacing: 10),
      itemCount: products.length,
      itemBuilder: (context, index) => ProductCard(
        name: products[index]['name']!,
        image: products[index]['image']!,
        price: products[index]['price']!,
      ),
    );
  }
}

// ================ KOLEKSYON GLOSS (NOUVO) ================
class GlossCollection extends StatelessWidget {
  final List<Map<String, String>> products = [
    {'name': 'Lip Gloss Brillant', 'image': 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=400', 'price': '850 HTG'},
    {'name': 'Rouge à Lèvres Mat', 'image': 'https://images.unsplash.com/photo-1586495777744-4413f21062fa?w=400&bw=1', 'price': '1200 HTG'},
    {'name': 'Baume à Lèvres Hydratant', 'image': 'https://images.unsplash.com/photo-1608248597279-f99c5b7d7a7a?w=400', 'price': '650 HTG'},
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(12),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.7, crossAxisSpacing: 10, mainAxisSpacing: 10),
      itemCount: products.length,
      itemBuilder: (context, index) => ProductCard(
        name: products[index]['name']!,
        image: products[index]['image']!,
        price: products[index]['price']!,
      ),
    );
  }
}

// ================ WIDGETS KORIJE (PRODUCT CARD) ================
class ProductCard extends StatelessWidget {
  final String name;
  final String image;
  final String price;

  ProductCard({required this.name, required this.image, required this.price});

  Future<void> _addToCart(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    List<String> cart = prefs.getStringList('user_cart') ?? [];
    cart.add("$name|$price|$image");
    await prefs.setStringList('user_cart', cart);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name ajoute!'), backgroundColor: Colors.green),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Expanded(child: Image.network(image, fit: BoxFit.cover, width: double.infinity)),
          Padding(
            padding: EdgeInsets.all(8),
            child: Column(
              children: [
                Text(name, style: TextStyle(fontWeight: FontWeight.bold), maxLines: 1),
                Text(price, style: TextStyle(color: Color(0xFFFFB6C1))),
                ElevatedButton(
                  onPressed: () => _addToCart(context),
                  child: Text('ACHTE'),
                  style: ElevatedButton.styleFrom(backgroundColor: Color(0xFFFFB6C1), foregroundColor: Colors.white),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}

// ================ PAGE PANYEN ================
class ShoppingListPage extends StatefulWidget {
  @override
  _ShoppingListPageState createState() => _ShoppingListPageState();
}

class _ShoppingListPageState extends State<ShoppingListPage> {
  List<String> cartItems = [];

  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  Future<void> _loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      cartItems = prefs.getStringList('user_cart') ?? [];
    });
  }

  Future<void> _removeItem(int index) async {
    final prefs = await SharedPreferences.getInstance();
    cartItems.removeAt(index);
    await prefs.setStringList('user_cart', cartItems);
    _loadCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Panyen Mwen"), backgroundColor: Color(0xFFFFB6C1)),
      body: cartItems.isEmpty
          ? Center(child: Text("Panyen ou vid!"))
          : ListView.builder(
        itemCount: cartItems.length,
        itemBuilder: (context, index) {
          List<String> details = cartItems[index].split('|');
          return ListTile(
            leading: Image.network(details[2], width: 50),
            title: Text(details[0]),
            subtitle: Text(details[1], style: TextStyle(color: Color(0xFFFFB6C1))),
            trailing: IconButton(
              icon: Icon(Icons.delete, color: Colors.red),
              onPressed: () => _removeItem(index),
            ),
          );
        },
      ),
    );
  }
}
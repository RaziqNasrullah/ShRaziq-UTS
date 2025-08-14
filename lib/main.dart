import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aplikasi Pemesanan',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: OrderingApp(),
    );
  }
}

// Model Menu
class Menu {
  final String id;
  final String nama;
  final double harga;
  final String gambar;

  Menu({
    required this.id,
    required this.nama,
    required this.harga,
    required this.gambar,
  });
}

// Model Pesanan
class Pesanan {
  final Menu menu;
  int quantity;

  Pesanan({
    required this.menu,
    required this.quantity,
  });
}

class OrderingApp extends StatefulWidget {
  @override
  _OrderingAppState createState() => _OrderingAppState();
}

class _OrderingAppState extends State<OrderingApp> {
  final List<Pesanan> _pesanan = [];

  // Data dummy menu
  final List<Menu> _menuList = [
    Menu(
      id: '1',
      nama: 'Nasi Goreng',
      harga: 25000,
      gambar: 'assets/images/nasi_goreng.jpg',
    ),
    Menu(
      id: '2',
      nama: 'Mie Ayam',
      harga: 20000,
      gambar: 'assets/images/mie_ayam.jpg',
    ),
    Menu(
      id: '3',
      nama: 'Ayam Bakar',
      harga: 30000,
      gambar: 'assets/images/ayam_bakar.jpg',
    ),
    Menu(
      id: '4',
      nama: 'Gado-gado',
      harga: 18000,
      gambar: 'assets/images/gado_gado.jpg',
    ),
    Menu(
      id: '5',
      nama: 'Soto Ayam',
      harga: 22000,
      gambar: 'assets/images/soto_ayam.jpg',
    ),
    Menu(
      id: '6',
      nama: 'Rendang',
      harga: 35000,
      gambar: 'assets/images/rendang.jpg',
    ),
  ];

  void _tambahKePesanan(Menu menu) {
    setState(() {
      // Cek apakah menu sudah ada di pesanan
      int index = _pesanan.indexWhere((p) => p.menu.id == menu.id);
      if (index != -1) {
        // Jika sudah ada, tambah quantity
        _pesanan[index].quantity++;
      } else {
        // Jika belum ada, tambah pesanan baru
        _pesanan.add(Pesanan(menu: menu, quantity: 1));
      }
    });

    // Tampilkan snackbar
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${menu.nama} ditambahkan ke keranjang'),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _hapusDariPesanan(String menuId) {
    setState(() {
      _pesanan.removeWhere((p) => p.menu.id == menuId);
    });
  }

  void _ubahQuantity(String menuId, int newQuantity) {
    setState(() {
      if (newQuantity <= 0) {
        _hapusDariPesanan(menuId);
      } else {
        int index = _pesanan.indexWhere((p) => p.menu.id == menuId);
        if (index != -1) {
          _pesanan[index].quantity = newQuantity;
        }
      }
    });
  }

  double _getTotalHarga() {
    return _pesanan.fold(0, (total, pesanan) => total + (pesanan.menu.harga * pesanan.quantity));
  }

  int _getJumlahJenisMenu() {
    return _pesanan.length;
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Aplikasi Pemesanan'),
          backgroundColor: Colors.orange,
          foregroundColor: Colors.white,
          actions: [
            Stack(
              children: [
                IconButton(
                  icon: Icon(Icons.shopping_cart),
                  onPressed: () {
                    DefaultTabController.of(context)?.animateTo(1);
                  },
                ),
                if (_pesanan.isNotEmpty)
                  Positioned(
                    right: 8,
                    top: 8,
                    child: Container(
                      padding: EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      constraints: BoxConstraints(
                        minWidth: 20,
                        minHeight: 20,
                      ),
                      child: Text(
                        '${_getJumlahJenisMenu()}',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.restaurant_menu), text: 'Menu'),
              Tab(icon: Icon(Icons.shopping_cart), text: 'Pesanan'),
            ],
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
          ),
        ),
        body: TabBarView(
          children: [
            _buildMenuView(),
            _buildPesananView(),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuView() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.orange.shade50, Colors.white],
        ),
      ),
      child: GridView.builder(
        padding: EdgeInsets.all(16),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.7,
        ),
        itemCount: _menuList.length,
        itemBuilder: (context, index) {
          final menu = _menuList[index];
          return Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  flex: 3,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                      color: Colors.grey.shade300,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                      child: Image.asset(
                        menu.gambar,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: Icon(
                              Icons.fastfood,
                              size: 50,
                              color: Colors.grey.shade600,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Padding(
                    padding: EdgeInsets.all(8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              menu.nama,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 2),
                            Text(
                              'Rp ${menu.harga.toStringAsFixed(0)}',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.orange.shade700,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: double.infinity,
                          height: 26,
                          child: ElevatedButton(
                            onPressed: () => _tambahKePesanan(menu),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.orange,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(6),
                              ),
                              padding: EdgeInsets.symmetric(vertical: 2),
                            ),
                            child: Text(
                              'Tambah',
                              style: TextStyle(
                                fontSize: 8,
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPesananView() {
    if (_pesanan.isEmpty) {
      return Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.orange.shade50, Colors.white],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.shopping_cart_outlined,
                size: 80,
                color: Colors.grey.shade400,
              ),
              SizedBox(height: 20),
              Text(
                'Keranjang Kosong',
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Tambahkan menu dari tab Menu',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.orange.shade50, Colors.white],
        ),
      ),
      child: Column(
        children: [
          // Header Info
          Container(
            margin: EdgeInsets.all(16),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Column(
                  children: [
                    Text(
                      'Jenis Menu',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    Text(
                      '${_getJumlahJenisMenu()}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
                Container(
                  height: 40,
                  width: 1,
                  color: Colors.grey.shade300,
                ),
                Column(
                  children: [
                    Text(
                      'Total Harga',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    Text(
                      'Rp ${_getTotalHarga().toStringAsFixed(0)}',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.orange,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // List Pesanan
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemCount: _pesanan.length,
              itemBuilder: (context, index) {
                final pesanan = _pesanan[index];
                return Card(
                  margin: EdgeInsets.only(bottom: 12),
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        // Gambar Menu
                        Container(
                          width: 60,
                          height: 60,
                          decoration: BoxDecoration(
                            color: Colors.grey.shade300,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(
                              pesanan.menu.gambar,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(
                                  Icons.fastfood,
                                  color: Colors.grey.shade600,
                                );
                              },
                            ),
                          ),
                        ),
                        SizedBox(width: 16),

                        // Info Menu
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                pesanan.menu.nama,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Rp ${pesanan.menu.harga.toStringAsFixed(0)}',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.orange.shade700,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),

                        // Quantity Controls
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                _ubahQuantity(pesanan.menu.id, pesanan.quantity - 1);
                              },
                              icon: Icon(Icons.remove_circle_outline),
                              color: Colors.red,
                            ),
                            Text(
                              '${pesanan.quantity}',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            IconButton(
                              onPressed: () {
                                _ubahQuantity(pesanan.menu.id, pesanan.quantity + 1);
                              },
                              icon: Icon(Icons.add_circle_outline),
                              color: Colors.green,
                            ),
                          ],
                        ),

                        // Delete Button
                        IconButton(
                          onPressed: () {
                            _hapusDariPesanan(pesanan.menu.id);
                          },
                          icon: Icon(Icons.delete),
                          color: Colors.red.shade400,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // Checkout Button
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
                  spreadRadius: 1,
                  blurRadius: 5,
                  offset: Offset(0, -2),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Implementasi checkout
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  padding: EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Checkout - Rp ${_getTotalHarga().toStringAsFixed(0)}',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
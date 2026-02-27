import 'package:flutter/material.dart';
import '../../login/controllers/auth_controller.dart'; // Sesuaikan path jika perlu

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final authC = AuthController();

    // Warna tema Pink Utama
    const Color primaryPink = Color(0xFFFF4081); // Pink cerah
    const Color bgPink = Color(0xFFFCE4EC); // Pink sangat muda untuk background

    return Scaffold(
      backgroundColor: Colors.grey[50], // Background abu-abu sangat terang
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. HEADER & SALDO (Tumpuk pakai Stack biar keren)
            Stack(
              clipBehavior: Clip.none,
              children: [
                // Background Pink Melengkung di atas
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFFFF80AB), primaryPink],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                  child: SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 10,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Halo, Everyone! 👋',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                'Asya Store',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                          CircleAvatar(
                            backgroundColor: Colors.white24,
                            child: IconButton(
                              icon: const Icon(
                                Icons.notifications_none,
                                color: Colors.white,
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Kartu Saldo (Ngambang di tengah)
                Positioned(
                  top: 120,
                  left: 20,
                  right: 20,
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.withOpacity(0.1),
                          blurRadius: 15,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Saldo Toko',
                              style: TextStyle(
                                color: Colors.grey[600],
                                fontSize: 13,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Rp 250.000',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: primaryPink,
                              ),
                            ),
                          ],
                        ),
                        // Tombol Isi Saldo
                        ElevatedButton.icon(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryPink,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            elevation: 0,
                          ),
                          icon: const Icon(
                            Icons.add_circle_outline,
                            color: Colors.white,
                            size: 18,
                          ),
                          label: const Text(
                            'Top Up',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Jarak untuk mengimbangi kartu saldo yang ngambang
            const SizedBox(height: 60),

            // 2. MENU LAYANAN (Grid 4x2)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: const Text(
                'Layanan Digital',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildMenu(
                          icon: Icons.phone_android,
                          color: Colors.blue,
                          title: 'Pulsa',
                          bg: bgPink,
                        ),
                      ),
                      Expanded(
                        child: _buildMenu(
                          icon: Icons.wifi,
                          color: Colors.orange,
                          title: 'Data',
                          bg: bgPink,
                        ),
                      ),
                      Expanded(
                        child: _buildMenu(
                          icon: Icons.sports_esports,
                          color: Colors.purple,
                          title: 'Top Up Game',
                          bg: bgPink,
                        ),
                      ),
                      Expanded(
                        child: _buildMenu(
                          icon: Icons.star,
                          color: Colors.amber,
                          title: 'App Premium',
                          bg: bgPink,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildMenu(
                          icon: Icons.electric_bolt,
                          color: Colors.yellow[700]!,
                          title: 'Token PLN',
                          bg: bgPink,
                        ),
                      ),
                      Expanded(
                        child: _buildMenu(
                          icon: Icons.receipt_long,
                          color: Colors.teal,
                          title: 'Tagihan',
                          bg: bgPink,
                        ),
                      ),
                      Expanded(
                        child: _buildMenu(
                          icon: Icons.local_offer,
                          color: Colors.redAccent,
                          title: 'Voucher',
                          bg: bgPink,
                        ),
                      ),
                      Expanded(
                        child: _buildMenu(
                          icon: Icons.power_settings_new,
                          color: Colors.red,
                          title: 'Logout',
                          bg: Colors.red[50]!,
                          onTap: () =>
                              authC.logout(), // FUNGSI LOGOUT TETAP ADA
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 3. PROMO SECTION
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Promo Hari Ini 🤩',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Lihat Semua',
                    style: TextStyle(
                      color: primaryPink,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Card Promo (Bisa di-scroll ke samping jika ditambahkan ListView, tapi ini static dulu biar simpel)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  _buildPromoCard(
                    title: 'Diskon Diamond MLBB 20%',
                    subtitle:
                        'Top up sekarang buat beli skin starlight terbaru!',
                    discountText: 'DISKON 20%',
                    cardColor: const Color(0xFF673AB7), // Ungu Game
                  ),
                  const SizedBox(height: 16),
                  _buildPromoCard(
                    title: 'Paket Data Telkomsel Murah',
                    subtitle: 'Kuota 50GB cuma Rp 80.000 khusus hari ini aja.',
                    discountText: 'FLASH SALE',
                    cardColor: primaryPink, // Pink Promo
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // --- WIDGET BANTUAN ---

  // 1. Menu Ikon Bulat
  Widget _buildMenu({
    required IconData icon,
    required Color color,
    required String title,
    required Color bg,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap ?? () {},
      child: Column(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(16), // Kotak agak bulat
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // 2. Promo Banner Card
  Widget _buildPromoCard({
    required String title,
    required String subtitle,
    required String discountText,
    required Color cardColor,
  }) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: cardColor.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Pola hiasan di background card
          Positioned(
            right: -20,
            top: -20,
            child: CircleAvatar(
              radius: 60,
              backgroundColor: Colors.white.withOpacity(0.1),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    discountText,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.9),
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

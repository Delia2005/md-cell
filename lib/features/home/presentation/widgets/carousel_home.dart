part of 'widget_home.dart';

class CarouselHome extends StatelessWidget {
  const CarouselHome({super.key});

  @override
  Widget build(BuildContext context) {
    // Data konten promo lengkap dengan URL Gambar
    final List<Map<String, dynamic>> promoItems = [
      {
        "title": "Ganti LCD Express",
        "subtitle": "Ditunggu Langsung Jadi!",
        // Gambar teknisi memperbaiki HP
        "imageUrl":
            "https://images.unsplash.com/photo-1601053163359-994c48383f7a?q=80&w=600&auto=format&fit=crop",
      },
      {
        "title": "Promo Pulsa Murah",
        "subtitle": "All Operator & Kuota Data",
        // Gambar abstrak/digital yang cocok untuk pulsa/data
        "imageUrl":
            "https://images.unsplash.com/photo-1562408590-e32931084e23?q=80&w=600&auto=format&fit=crop",
      },
      {
        "title": "Service Mati Total",
        "subtitle": "Konsultasi & Cek Gratis!",
        // Gambar papan sirkuit/mesin HP
        "imageUrl":
            "https://images.unsplash.com/photo-1591799264318-7e698ddb7c1d?q=80&w=600&auto=format&fit=crop",
      },
      {
        "title": "Aksesoris Lengkap",
        "subtitle": "Diskon 20% Case & Charger",
        // Gambar tumpukan aksesoris HP
        "imageUrl":
            "https://images.unsplash.com/photo-1601053163359-994c48383f7a?q=80&w=600&auto=format&fit=crop", // Ganti dengan gambar aksesoris jika ada
      },
    ];

    return CarouselSlider(
      options: CarouselOptions(
        height: 180.0, // Sedikit ditinggikan agar gambar lebih terasa
        aspectRatio: 16 / 9,
        viewportFraction: 0.9, // Dibuat lebih lebar
        initialPage: 0,
        enableInfiniteScroll: true,
        autoPlay: true,
        autoPlayInterval: const Duration(
          seconds: 5,
        ), // Beri waktu lebih lama untuk membaca
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        autoPlayCurve: Curves.fastOutSlowIn,
        enlargeCenterPage: true,
        scrollDirection: Axis.horizontal,
      ),
      items: promoItems.map((item) {
        return Builder(
          builder: (BuildContext context) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 5.0),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0),
                // Shadow agar pop-up
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              // Menggunakan ClipRRect agar gambar mengikuti radius container
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15.0),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // 1. Gambar Background (Menggunakan NetworkImage untuk contoh)
                    Image.network(
                      item['imageUrl'],
                      fit: BoxFit.cover, // Gambar memenuhi container
                      // Placeholder saat loading (opsional tapi disarankan)
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: Colors.grey[300],
                          child: const Center(
                            child: CircularProgressIndicator(),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          color: Colors.grey,
                          child: const Icon(Icons.broken_image),
                        );
                      },
                    ),

                    // 2. Gradient Overlay (Lapisan gelap agar teks terbaca)
                    Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.8), // Gelap di bawah
                            Colors.black.withOpacity(0.1), // Transparan di atas
                          ],
                        ),
                      ),
                    ),

                    // 3. Konten Teks
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.end, // Teks di posisi bawah
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title'],
                            style: const TextStyle(
                              fontSize: 22.0,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              // Tambahkan shadow pada teks agar lebih kontras
                              shadows: [
                                Shadow(
                                  offset: Offset(1, 1),
                                  blurRadius: 2,
                                  color: Colors.black,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            item['subtitle'],
                            style: const TextStyle(
                              fontSize: 14.0,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      }).toList(),
    );
  }
}

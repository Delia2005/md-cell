part of 'home.dart';

class IncomeWidget extends StatefulWidget {
  IncomeWidget({super.key});

  @override
  State<IncomeWidget> createState() => _IncomeWidgetState();
}

class _IncomeWidgetState extends State<IncomeWidget> {
  bool _isBalanceVisible = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        // Kita bungkus Column agar bisa menaruh tombol di atas Row
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Text(
                  "Ringkasan Kas",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),

                // Tombol Visibility Utama
              ],
            ),
          ),
          Row(
            children: [
              BalanceCard(
                title: "Saldo Masuk",
                amount: "Rp 15.250.000",
                iconButton: Icons.visibility,
                onIconPressed: () {
                  print("Saldo Masuk");
                },
              ),
              const SizedBox(width: 12),
              BalanceCard(
                title: "Saldo Keluar",
                amount: "Rp 8.400.000",
                iconButton: Icons.visibility,
                onIconPressed: () {
                  print("saldo Keluar");
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

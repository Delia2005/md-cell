part of 'widget_home.dart';

class CardHome extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final IconData iconData; // Menggunakan IconData lebih fleksibel

  const CardHome({
    super.key,
    required this.onPressed,
    required this.title,
    required this.iconData, // Nama variabel disesuaikan agar konsisten
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          onTap: onPressed, // Langsung panggil fungsinya di sini
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(iconData, size: 40, color: Colors.blue),
                const SizedBox(height: 8),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 12.0,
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

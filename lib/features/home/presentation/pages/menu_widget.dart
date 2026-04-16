part of 'home.dart';

class MenuWiget extends StatelessWidget {
  const MenuWiget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Flexible(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            CardHome(
              title: "Inventory",
              iconData: Icons.inventory_2,
              onPressed: () {
                print("Navigasi ke halaman Inventory");
                // Navigator.push(...)
              },
            ),
            CardHome(
              title: "Service HP",
              iconData: Icons.phone_android,
              onPressed: () {
                print("Navigasi ke halaman Service HP");
                // Navigator.push(...)
              },
            ),
            CardHome(
              title: "Utang Piutang",
              iconData: Icons.assessment_rounded,
              onPressed: () {
                print("Navigasi ke halaman utang");
                // Navigator.push(...)
              },
            ),
            CardHome(
              title: "Keuangan",
              iconData: Icons.bar_chart_rounded,
              onPressed: () {
                print("Navigasi ke halaman Keuangan");
                // Navigator.push(...)
              },
            ),
          ],
        ),
      ),
    );
  }
}


import 'package:material_ui/material_ui.dart';
import 'package:number_game/view/firstscreen_view.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: FirstscreenView(),
      debugShowCheckedModeBanner: false,);
  }
}

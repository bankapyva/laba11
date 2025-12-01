import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ShapeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF6ECFF),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFC9A7FF),
          centerTitle: true,
          elevation: 0,
          foregroundColor: Colors.black,
        ),
        sliderTheme: const SliderThemeData(
          activeTrackColor: Color(0xFF6A1B9A),
          thumbColor: Color(0xFF6A1B9A),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Flutter Demo Home Page")),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          SizedBox(height: 12),
          SliderSection(),
          SizedBox(height: 20),
          Center(child: PreviewContainer()),
        ],
      ),
    );
  }
}

// PROVIDER
class ShapeProvider extends ChangeNotifier {
  double width = 25;
  double height = 25;
  double radius = 0;

  void setWidth(double v) {
    width = v;
    notifyListeners();
  }

  void setHeight(double v) {
    height = v;
    notifyListeners();
  }

  void setRadius(double v) {
    radius = v;
    notifyListeners();
  }
}

// SLIDER
class SliderSection extends StatelessWidget {
  const SliderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final shape = Provider.of<ShapeProvider>(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Width: ${shape.width.toStringAsFixed(2)}"),
          Slider(
            min: 20,
            max: 100,
            value: shape.width,
            onChanged: (v) => shape.setWidth(v),
          ),
          const SizedBox(height: 12),

          Text("Height: ${shape.height.toStringAsFixed(2)}"),
          Slider(
            min: 20,
            max: 100,
            value: shape.height,
            onChanged: (v) => shape.setHeight(v),
          ),
          const SizedBox(height: 12),

          Text("Radius: ${shape.radius.toStringAsFixed(2)}"),
          Slider(
            min: 0,
            max: 100,
            value: shape.radius,
            onChanged: (v) => shape.setRadius(v),
          ),
        ],
      ),
    );
  }
}

// PREVIEW
class PreviewContainer extends StatelessWidget {
  const PreviewContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ShapeProvider>(
      builder: (_, shape, __) {
        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: shape.width,
          height: shape.height,
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(shape.radius),
            ),
          ),
        );
      },
    );
  }
}

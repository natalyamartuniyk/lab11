import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'color_provider.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: const Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              PreviewContainer(),
              const SizedBox(height: 50),
              ColorSliders(),

            ],
          ),
        ),
      ),
    );
  }
}

class PreviewContainer extends StatelessWidget {
  const PreviewContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ColorProvider>(
      builder: (context, provider, child) {
        return Container(
          width: 150,
          height: 150,
          decoration: BoxDecoration(
            color: provider.currentColor,
          ),
        );
      },
    );
  }
}

class ColorSliders extends StatelessWidget {
  const ColorSliders({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<ColorProvider>();
    final readProvider = context.read<ColorProvider>();

    return Column(
      children: [
        Text('Red: ${provider.red.toInt()}'),
        Slider(
          value: provider.red,
          min: 0,
          max: 255,
          onChanged: (newValue) {
            readProvider.updateRed(newValue);
          },
        ),

        const SizedBox(height: 20),

        Text('Green: ${provider.green.toInt()}'),
        Slider(
          value: provider.green,
          min: 0,
          max: 255,
          onChanged: (newValue) {
            readProvider.updateGreen(newValue);
          },
        ),

        const SizedBox(height: 20),

        Text('Blue: ${provider.blue.toInt()}'),
        Slider(
          value: provider.blue,
          min: 0,
          max: 255,
          onChanged: (newValue) {
            readProvider.updateBlue(newValue);
          },
        ),

      ],
    );

  }
}
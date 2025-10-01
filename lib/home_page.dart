import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _controller.repeat(reverse: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Sequential Dot Loader'), centerTitle: true),
      body: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 8,
              children: [
                DotWidget(
                  controller: _controller,
                  beginInterval: 0.0,
                  endInterval: 0.5,
                ),
                DotWidget(
                  controller: _controller,
                  beginInterval: 0.2,
                  endInterval: 0.7,
                ),
                DotWidget(
                  controller: _controller,
                  beginInterval: 0.4,
                  endInterval: 0.9,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class DotWidget extends StatefulWidget {
  const DotWidget({
    super.key,
    required this.beginInterval,
    required this.endInterval,
    required this.controller,
  });

  final double beginInterval;
  final double endInterval;

  final AnimationController controller;

  @override
  State<DotWidget> createState() => _DotWidgetState();
}

class _DotWidgetState extends State<DotWidget> {
  late Animation<double> scaleAnimation;
  late Animation<double> opacityAnimation;

  @override
  void initState() {
    scaleAnimation = Tween<double>(begin: 0.5, end: 1.5).animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: Interval(
          widget.beginInterval,
          widget.endInterval,
          curve: Curves.bounceInOut,
        ),
      ),
    );
    opacityAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: widget.controller,
        curve: Interval(
          widget.beginInterval,
          widget.endInterval,
          curve: Curves.bounceInOut,
        ),
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Opacity(
        opacity: opacityAnimation.value,
        child: Transform.scale(
          scale: scaleAnimation.value,
          child: Container(
            width: 20,
            height: 20,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor,
              shape: BoxShape.circle,
            ),
          ),
        ),
      ),
    );
  }
}

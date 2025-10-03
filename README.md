# Advanced Animation Chain

A Flutter widget that creates a beautiful loading sequence with three dots that scale and fade in sequential order using advanced animation techniques.

## Features

- 🔄 **Sequential Animations**: Three dots animate one after another in perfect sequence
- ⚡ **Dual Animations**: Combined scale and opacity transformations
- ♾️ **Continuous Looping**: Smooth, infinite animation cycle
- 🎯 **Proper Animation Controller**: Correct lifecycle management with disposal
- 📈 **Smooth Curves**: Custom animation curves for natural motion
- 🎨 **Customizable**: Easy to customize colors, sizes, and timing

## Getting Started

### Prerequisites

- Flutter SDK (version 3.0 or higher)
- Dart (version 2.17 or higher)

### Installation

1. Add to your project:
```bash
flutter pub add provider  # if using state management
```

2. Import the widget:
```dart
import 'package:your_project/loading_animation.dart';
```

## Usage

### Basic Implementation

```dart
LoadingAnimation(
  dotColor: Colors.blue,
  dotSize: 12.0,
  animationDuration: 1200,
  curve: Curves.easeInOut,
)
```

### Advanced Usage

```dart
class MyLoadingScreen extends StatefulWidget {
  @override
  _MyLoadingScreenState createState() => _MyLoadingScreenState();
}

class _MyLoadingScreenState extends State<MyLoadingScreen> 
    with SingleTickerProviderStateMixin {
    
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();  // Proper disposal
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: LoadingAnimation(
          controller: _controller,
          dotColors: [Colors.red, Colors.green, Colors.blue],
        ),
      ),
    );
  }
}
```

## Features in Detail

### Animation Sequence
1. **Dot 1**: Scales up and fades in
2. **Dot 2**: Follows with slight delay
3. **Dot 3**: Completes the sequence
4. **Reset**: All dots return to initial state and repeat

### Animation Properties
- **Scale**: 0.5 → 1.0 → 0.5
- **Opacity**: 0.3 → 1.0 → 0.3
- **Delay**: 200ms between each dot
- **Curve**: Smooth easing for natural motion

### Technical Implementation
- **AnimationController**: Manages animation lifecycle
- **Tween Sequences**: For scale and opacity animations
- **Interval Curves**: Controls timing of each dot
- **Proper Disposal**: Prevents memory leaks

## Customization Options

| Parameter | Type | Default | Description |
|-----------|------|---------|-------------|
| `dotColor` | `Color` | `Colors.blue` | Single color for all dots |
| `dotColors` | `List<Color>` | `null` | Individual colors for each dot |
| `dotSize` | `double` | `12.0` | Size of each dot |
| `animationDuration` | `int` | `1500` | Duration of one complete cycle |
| `curve` | `Curve` | `Curves.easeInOut` | Animation curve |
| `spacing` | `double` | `8.0` | Space between dots |

## Code Structure

```
lib/
├── loading_animation.dart      # Main animation widget
├── animated_dot.dart          # Individual dot widget
└── animation_sequence.dart    # Animation sequence logic
```

## Example Implementation

```dart
class LoadingAnimation extends StatefulWidget {
  final List<Color>? dotColors;
  final double dotSize;
  final Duration duration;
  final Curve curve;

  const LoadingAnimation({
    super.key,
    this.dotColors,
    this.dotSize = 12.0,
    this.duration = const Duration(milliseconds: 1500),
    this.curve = Curves.easeInOut,
  });

  @override
  State<LoadingAnimation> createState() => _LoadingAnimationState();
}

class _LoadingAnimationState extends State<LoadingAnimation> 
    with SingleTickerProviderStateMixin {
  
  late AnimationController _controller;
  late List<Animation<double>> _scaleAnimations;
  late List<Animation<double>> _opacityAnimations;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _controller.repeat();  // Start looping
  }

  void _initializeAnimations() {
    _controller = AnimationController(
      duration: widget.duration,
      vsync: this,
    );

    // Create staggered animations for each dot
    _scaleAnimations = List.generate(3, (index) {
      return TweenSequence([
        TweenSequenceItem(tween: Tween(begin: 0.5, end: 1.0), weight: 1),
        TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.5), weight: 1),
      ]).animate(CurvedAnimation(
        parent: _controller,
        curve: Interval(
          index * 0.2,
          1.0 - (2 - index) * 0.2,
          curve: widget.curve,
        ),
      ));
    });

    _opacityAnimations = List.generate(3, (index) {
      return TweenSequence([
        TweenSequenceItem(tween: Tween(begin: 0.3, end: 1.0), weight: 1),
        TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.3), weight: 1),
      ]).animate(CurvedAnimation(
        parent: _controller,
        curve: Interval(
          index * 0.2,
          1.0 - (2 - index) * 0.2,
          curve: widget.curve,
        ),
      ));
    });
  }

  @override
  void dispose() {
    _controller.dispose();  // Critical: Prevent memory leaks
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimations[index].value,
              child: Opacity(
                opacity: _opacityAnimations[index].value,
                child: Container(
                  width: widget.dotSize,
                  height: widget.dotSize,
                  margin: EdgeInsets.symmetric(horizontal: widget.dotSize / 3),
                  decoration: BoxDecoration(
                    color: widget.dotColors?[index] ?? Colors.blue,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          },
        );
      }),
    );
  }
}
```

## Best Practices Implemented

- ✅ **Proper AnimationController disposal**
- ✅ **SingleTickerProviderStateMixin for efficiency**
- ✅ **Tween sequences for complex animations**
- ✅ **Interval curves for sequential timing**
- ✅ **Memory leak prevention**
- ✅ **Smooth 60fps animations**

## Performance Considerations

- Uses `AnimatedBuilder` for efficient rebuilds
- Single controller manages all animations
- Minimal widget tree during animations
- Proper disposal prevents memory leaks

## Contributing

Contributions are welcome! Please feel free to submit pull requests or open issues for bugs and feature requests.

## License

This project is licensed under the MIT License.

---
https://github.com/user-attachments/assets/ea7a1b37-abc3-48ea-b265-b3b8ace6cec6
**Enjoy creating beautiful loading animations! ✨**

*Built with ❤️ using Flutter*

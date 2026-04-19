import 'package:flutter/material.dart';

class StatSlider extends StatefulWidget {
  final Color color;
  final String label;

  const StatSlider({super.key, required this.color, required this.label});

  @override
  State<StatSlider> createState() => _StatSliderState();
}

class _StatSliderState extends State<StatSlider>
    with AutomaticKeepAliveClientMixin {
  final Color disabledColor = Colors.grey;
  final double circleRadius = 50;

  double? value;

  String get displayValue => value == null ? "--" : value!.toStringAsFixed(0);

  Color get displayColor => value == null ? disabledColor : widget.color;

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);

    return Padding(
      padding: EdgeInsetsGeometry.symmetric(horizontal: 16),
      child: Column(
        children: [
          Text(widget.label, style: const TextStyle(fontSize: 16)),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 16,
                    trackShape: const RoundedRectSliderTrackShape(),
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 14,
                    ),
                  ),
                  child: Slider(
                    min: 0,
                    max: 10,
                    divisions: 10,
                    value: value ?? 0,
                    activeColor: displayColor,
                    onChanged: (newValue) {
                      setState(() {
                        value = newValue;
                      });
                    },
                  ),
                ),
              ),

              GestureDetector(
                onDoubleTap: () => setState(() {
                  value = null;
                }),
                // Oval with shadow
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey,
                        blurRadius: 1,
                        spreadRadius: 1,
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: Container(
                      width: circleRadius,
                      height: circleRadius,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: displayColor),
                      child: Text(
                        displayValue.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          shadows: [
                            Shadow(color: Colors.black, blurRadius: 15),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

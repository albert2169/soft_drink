import 'package:flutter/material.dart';

class SoftDrinkWidget extends StatefulWidget {
  final String softDrinkInfo;
  final String bottleImage;
  final String logoImage;
  final Color softDrinkBackgroundColor;
  final double bottlePositionDifference;
  const SoftDrinkWidget({
    super.key,
    required this.softDrinkInfo,
    required this.bottleImage,
    required this.logoImage,
    required this.softDrinkBackgroundColor,
    this.bottlePositionDifference = 0,
  });

  @override
  State<SoftDrinkWidget> createState() => _SoftDrinkWidgetState();
}

class _SoftDrinkWidgetState extends State<SoftDrinkWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  bool isExpanded = false;
  double _bottleCurrentPosition = 0;
  double _bottleStartPosition = 0;
  double _bottleEndPosition = -20;
  static const double _collapsedSize = 120;
  static const double _expandedWidth = 600;
  static const double _expandedHeight = 120;
  static const double _bottleHeightExpanded = 140;

  @override
  void initState() {
    super.initState();
    _bottleEndPosition += widget.bottlePositionDifference;
    _bottleStartPosition += widget.bottlePositionDifference;
    _controller = AnimationController(
      duration: const Duration(seconds: 1),
      vsync: this,
    );

    _controller.addListener(() {
      setState(() {
        _bottleCurrentPosition = _calculateBottleCurrentPosition();
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool showBottle = false;
    if (_controller.status == AnimationStatus.forward &&
        _bottleCurrentPosition != _bottleStartPosition) {
      showBottle = true;
    } else if (_bottleCurrentPosition == _bottleEndPosition) {
      showBottle = true;
    }

    return GestureDetector(
      onTap: () {
        setState(() => isExpanded = !isExpanded);
        if (isExpanded) {
          _controller.forward();
        } else {
          _controller.reverse();
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(top: 55),
        child: Center(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              AnimatedContainer(
                duration: const Duration(seconds: 1),
                curve: Curves.easeInOutCubic,
                width: isExpanded ? _expandedWidth : _collapsedSize,
                height: isExpanded ? _expandedHeight : _collapsedSize,
                padding: isExpanded
                    ? const EdgeInsets.symmetric(horizontal: 16)
                    : EdgeInsets.zero,
                decoration: BoxDecoration(
                  color: isExpanded
                      ? widget.softDrinkBackgroundColor
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(
                    isExpanded ? 16 : _collapsedSize / 2,
                  ),
                ),
                child: isExpanded
                    ? Row(
                        children: [
                          Flexible(
                            child: Text(
                              widget.softDrinkInfo,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const SizedBox(width: 50),
                        ],
                      )
                    : Center(
                        child: CircleAvatar(
                          radius: 60,
                          backgroundColor: Colors.transparent,
                          child: Image.asset(
                            widget.logoImage,
                            width: _collapsedSize,
                            height: _collapsedSize,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
              ),
              if (showBottle)
                Positioned(
                  right: _bottleCurrentPosition,
                  top: -50,
                  child: Image.asset(
                    widget.bottleImage,
                    fit: BoxFit.contain,
                    height: _bottleHeightExpanded,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  double _calculateBottleCurrentPosition() {
    return _bottleStartPosition +
        (_bottleEndPosition - _bottleStartPosition) * _controller.value;
  }
}
//https://www.freeiconspng.com/img/42983
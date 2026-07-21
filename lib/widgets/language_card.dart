import 'package:dash_flags/dash_flags.dart';
import 'package:flutter/material.dart';

class LanguageCard extends StatefulWidget {
  const LanguageCard({
    super.key,
    required this.title,
    required this.code,
    required this.onPress,
    this.isSelected = false,
    required this.tileColor,
    required this.selectedTileColor,
    required this.borderColor,
    required this.selectedBorderColor,
    required this.titleColor,
    required this.selectedTitleColor,
    required this.trailing,
  });
  final String title;
  final String code;
  final Function onPress;
  final bool isSelected;
  final Color tileColor;
  final Color selectedTileColor;
  final Color borderColor;
  final Color selectedBorderColor;
  final Color titleColor;
  final Color selectedTitleColor;
  final Icon trailing;
  @override
  State<LanguageCard> createState() => _LanguageCardState();
}

class _LanguageCardState extends State<LanguageCard> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      minTileHeight: 100,
      leading: LanguageFlag(
        // dash_flags 0.1.1 does not define zh_CN. Its zh asset is the
        // Simplified Chinese flag, so map the public locale code to it.
        language: Language.fromCode(
          widget.code == 'zh_CN' ? 'zh' : widget.code,
        ),
        height: 50,
      ),
      tileColor: widget.isSelected
          ? widget.selectedTileColor
          : widget.tileColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: widget.isSelected
            ? BorderSide(
                color: widget.isSelected
                    ? widget.selectedBorderColor
                    : widget.borderColor,
                width: 2,
              )
            : BorderSide.none,
      ),
      title: Text(
        widget.title,
        style: TextStyle(
          color: widget.isSelected
              ? widget.selectedTitleColor
              : widget.titleColor,
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
      trailing: widget.isSelected ? widget.trailing : null,
      onTap: () => widget.onPress(),
    );
  }
}

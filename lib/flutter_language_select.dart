import 'package:flutter/material.dart';
import 'package:flutter_language_select/utils/utils.dart';
import 'package:flutter_language_select/widgets/language_card.dart';

class FlutterLanguageSelect extends StatefulWidget {
  const FlutterLanguageSelect({
    super.key,
    required this.onSelect,
    this.tileColor = Colors.white,
    this.selectedTileColor = Colors.white,
    this.borderColor = Colors.transparent,
    this.selectedBorderColor = Colors.blue,
    this.titleColor = Colors.black,
    this.selectedTitleColor = Colors.blue,
    this.trailing = const Icon(Icons.check, color: Colors.blue, size: 30),
    this.initialLanguageCode = '',
  });
  final Function onSelect;
  final Color tileColor;
  final Color selectedTileColor;
  final Color borderColor;
  final Color selectedBorderColor;
  final Color titleColor;
  final Color selectedTitleColor;
  final Icon trailing;
  final String initialLanguageCode;

  @override
  State<FlutterLanguageSelect> createState() => _FlutterLanguageSelectState();
}

class _FlutterLanguageSelectState extends State<FlutterLanguageSelect> {
  List languages = [];
  String selectedLanguageCode = '';
  final ScrollController controller = ScrollController();
  final double itemHeight = 100.0;
  @override
  void initState() {
    super.initState();
    setState(() {
      languages = Utils.languagesData;
    });
    if (widget.initialLanguageCode != '') {
      setState(() {
        selectedLanguageCode = widget.initialLanguageCode;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final int index = languages.indexWhere(
          (data) => data['code'] == widget.initialLanguageCode,
        );
        controller.jumpTo(index * itemHeight);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Flexible(
      child: Material(
        color: Colors.transparent,
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: languages.length,
          controller: controller,
          itemBuilder: (builderContext, index) {
            return LanguageCard(
              title: languages[index]['name'],
              code: languages[index]['code'],
              isSelected: selectedLanguageCode == languages[index]['code'],
              onPress: () {
                setState(() {
                  selectedLanguageCode = languages[index]['code'];
                });
                widget.onSelect(
                  languages[index]['code'],
                  languages[index]['name'],
                );
              },
              tileColor: widget.tileColor,
              selectedTileColor: widget.selectedTileColor,
              borderColor: widget.borderColor,
              selectedBorderColor: widget.selectedBorderColor,
              titleColor: widget.titleColor,
              selectedTitleColor: widget.selectedTitleColor,
              trailing: widget.trailing,
            );
          },
          separatorBuilder: (context, index) => SizedBox(height: 10),
        ),
      ),
    );
  }
}

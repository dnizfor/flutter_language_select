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
    this.allowedLanguageCodes,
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
  final List<String>? allowedLanguageCodes;

  @override
  State<FlutterLanguageSelect> createState() => _FlutterLanguageSelectState();
}

class _FlutterLanguageSelectState extends State<FlutterLanguageSelect> {
  List<Map<String, String>> languages = [];
  String selectedLanguageCode = '';
  final ScrollController controller = ScrollController();
  final double itemHeight = 100.0;
  @override
  void initState() {
    super.initState();
    languages = Utils.filterLanguages(widget.allowedLanguageCodes);
    if (widget.initialLanguageCode != '') {
      final int index = languages.indexWhere(
        (data) =>
            data['code']?.toLowerCase() ==
            widget.initialLanguageCode.toLowerCase(),
      );
      if (index >= 0) {
        selectedLanguageCode = languages[index]['code']!;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (controller.hasClients) {
            controller.jumpTo(index * itemHeight);
          }
        });
      }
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
              title: languages[index]['name']!,
              code: languages[index]['code']!,
              isSelected: selectedLanguageCode == languages[index]['code'],
              onPress: () {
                setState(() {
                  selectedLanguageCode = languages[index]['code']!;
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

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}

import 'package:flutter/material.dart';
import 'package:translator/translator.dart';

class LanguageTranslatorPage extends StatefulWidget {
  const LanguageTranslatorPage({super.key});

  @override
  State<LanguageTranslatorPage> createState() => _LanguageTranslatorPageState();
}

class _LanguageTranslatorPageState extends State<LanguageTranslatorPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController languageController = TextEditingController();

  final List<String> languages = [
    'Arabic', 'English', 'French', 'Spanish', 'German',
    'Russian', 'Chinese', 'Japanese', 'Italian', 'Hindi',
  ];

  String originallanguage = "Arabic";
  String destinationlanguage = "English";
  String output = "";
  bool isLoading = false;

  void swapLanguages() {
    setState(() {
      String tempLang = originallanguage;
      originallanguage = destinationlanguage;
      destinationlanguage = tempLang;

      if (output.isNotEmpty && output != "Error in translation") {
        String tempText = languageController.text;
        languageController.text = output;
        output = tempText;
      }
    });
  }

  void translate(String src, String dest, String input) async {
    if (input.trim().isEmpty) return;
    setState(() => isLoading = true);

    try {
      final translator = GoogleTranslator();
      var translation = await translator.translate(input, from: src, to: dest);
      setState(() {
        output = translation.text;
        isLoading = false;
      });
    } catch (e) {
      setState(() {
        output = "Error in translation";
        isLoading = false;
      });
    }
  }

  String getLanguageCode(String language) {
    Map<String, String> languageMap = {
      'English': 'en', 'Arabic': 'ar', 'French': 'fr', 'Spanish': 'es',
      'German': 'de', 'Russian': 'ru', 'Chinese': 'zh-cn', 'Japanese': 'ja',
      'Italian': 'it', 'Hindi': 'hi',
    };
    return languageMap[language] ?? "en";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        // تم تغيير التدرج هنا من البنفسجي إلى الرمادي الفحمي والأسود
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff232526), // رمادي كربوني
              Color(0xff121212), // أسود عميق
              Color(0xff000000), // أسود خالص
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 30),
                Text(
                  "Smart Translator".toUpperCase(),
                  style: const TextStyle(
                    color: Color(0xffd4af37), // ذهبي مطفي
                    fontSize: 20,
                    fontWeight: FontWeight.w300,
                    letterSpacing: 5.0,
                  ),
                ),
                const SizedBox(height: 40),

                // منطقة اختيار اللغات
                _buildGlassContainer(
                  child: Row(
                    children: [
                      Expanded(
                        child: _buildLanguageDropdown(
                          originallanguage,
                          (val) => setState(() => originallanguage = val!),
                        ),
                      ),
                      IconButton(
                        onPressed: swapLanguages,
                        icon: const Icon(
                          Icons.swap_horizontal_circle_outlined,
                          color: Color(0xffd4af37),
                          size: 35,
                        ),
                      ),
                      Expanded(
                        child: _buildLanguageDropdown(
                          destinationlanguage,
                          (val) => setState(() => destinationlanguage = val!),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 25),

                // حقل الإدخال
                Expanded(
                  flex: 3,
                  child: _buildGlassContainer(
                    child: Form(
                      key: _formKey,
                      child: TextFormField(
                        controller: languageController,
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                        style: const TextStyle(color: Colors.white, fontSize: 18),
                        decoration: const InputDecoration(
                          hintText: "Enter text to translate...",
                          hintStyle: TextStyle(color: Colors.white24),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.all(20),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // زر الترجمة الذهبي
                GestureDetector(
                  onTap: () {
                    if (_formKey.currentState!.validate()) {
                      translate(
                        getLanguageCode(originallanguage),
                        getLanguageCode(destinationlanguage),
                        languageController.text,
                      );
                    }
                  },
                  child: Container(
                    width: double.infinity,
                    height: 55,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xffbf953f),
                          Color(0xfffcf6ba),
                          Color(0xffb38728),
                        ],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Center(
                      child: isLoading
                          ? const CircularProgressIndicator(color: Color(0xff1a1a1a))
                          : const Text(
                              "TRANSLATE",
                              style: TextStyle(
                                color: Color(0xff1a1a1a),
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 2,
                              ),
                            ),
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // منطقة النتيجة
                Expanded(
                  flex: 3,
                  child: _buildGlassContainer(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 20, top: 15),
                          child: Text(
                            "TRANSLATION",
                            style: TextStyle(
                              color: Color(0xffd4af37),
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                        const Divider(color: Colors.white10, indent: 20, endIndent: 20),
                        Expanded(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                            child: Text(
                              output.isEmpty ? "Waiting for input..." : output,
                              style: TextStyle(
                                color: output.isEmpty ? Colors.white24 : Colors.white,
                                fontSize: 20,
                                height: 1.6,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // تم تعديل الشفافية هنا لتناسب الخلفية الكربونية الجديدة
  Widget _buildGlassContainer({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04), 
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: child,
    );
  }

  Widget _buildLanguageDropdown(String currentVal, Function(String?) onChange) {
    return DropdownButtonHideUnderline(
      child: DropdownButton<String>(
        value: currentVal,
        isExpanded: true,
        dropdownColor: const Color(0xff1a1a1a),
        icon: const Icon(Icons.arrow_drop_down, color: Color(0xffd4af37)),
        alignment: Alignment.center,
        items: languages.map((String item) {
          return DropdownMenuItem(
            value: item,
            child: Center(
              child: Text(
                item,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          );
        }).toList(),
        onChanged: onChange,
      ),
    );
  }
}
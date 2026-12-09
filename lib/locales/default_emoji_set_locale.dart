import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:material_ui/material_ui.dart';

/// Returns every built-in locale set keyed by its IETF language code.
///
/// Pass this to [HybridEmojiSearchIndex.build] or
/// [EmojiPickerUtils.searchEmojiHybrid] to enable cross-language search
/// across all supported languages.
Map<String, List<CategoryEmoji>> getAllDefaultLocaleSets() => {
      'ar': emojiSetArabic,
      'de': emojiSetGerman,
      'en': emojiSetEnglish,
      'es': emojiSetSpanish,
      'fr': emojiSetFrance,
      'hi': emojiSetHindi,
      'id': emojiSetIndonesian,
      'it': emojiSetItalian,
      'ja': emojiSetJapanese,
      'nl': emojiSetDutch,
      'pt': emojiSetPortuguese,
      'ru': emojiSetRussian,
      'uk': emojiSetUkrainian,
      'zh': emojiSetChinese,
    };

/// Default value of [Config.emojiSet]: always returns [emojiSetEnglish].
///
/// Only the English set is referenced, so the other bundled locales are
/// tree-shaken from release builds unless the app uses them elsewhere.
List<CategoryEmoji> getEnglishEmojiSet(Locale locale) => emojiSetEnglish;

/// Returns the emoji set matching [locale] from all locales bundled with the
/// package, falling back to English.
///
/// Pass it as [Config.emojiSet] to opt in to automatic localization. This
/// references every bundled locale, so all of them are compiled into the app.
/// To ship only the languages you need, write a similar function that returns
/// just those sets.
List<CategoryEmoji> getEmojiSetFromAllLocales(Locale locale) {
  switch (locale.languageCode) {
    case 'ar':
      return emojiSetArabic;
    case 'de':
      return emojiSetGerman;
    case 'en':
      return emojiSetEnglish;
    case 'es':
      return emojiSetSpanish;
    case 'fr':
      return emojiSetFrance;
    case 'hi':
      return emojiSetHindi;
    case 'id':
      return emojiSetIndonesian;
    case 'it':
      return emojiSetItalian;
    case 'ja':
      return emojiSetJapanese;
    case 'nl':
      return emojiSetDutch;
    case 'pt':
      return emojiSetPortuguese;
    case 'ru':
      return emojiSetRussian;
    case 'uk':
      return emojiSetUkrainian;
    case 'zh':
      return emojiSetChinese;
    default:
      return emojiSetEnglish;
  }
}

/// Renamed to [getEmojiSetFromAllLocales].
@Deprecated('Use getEmojiSetFromAllLocales instead.')
List<CategoryEmoji> getDefaultEmojiLocale(Locale locale) =>
    getEmojiSetFromAllLocales(locale);

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
      : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Everyday, we\'ll add new films and hymens...Stay tuned'**
  String get homeTitle;

  /// No description provided for @filmsTitle.
  ///
  /// In en, this message translates to:
  /// **'Movies'**
  String get filmsTitle;

  /// No description provided for @musicTitle.
  ///
  /// In en, this message translates to:
  /// **'Hymns'**
  String get musicTitle;

  /// No description provided for @bookTitle.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get bookTitle;

  /// No description provided for @activitiesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sunday School Activities'**
  String get activitiesTitle;

  /// No description provided for @audioStoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio Stories'**
  String get audioStoriesTitle;

  /// No description provided for @popeTitle.
  ///
  /// In en, this message translates to:
  /// **'Pope\'s Word'**
  String get popeTitle;

  /// No description provided for @flashDriveTitle.
  ///
  /// In en, this message translates to:
  /// **'Providing computer lessons'**
  String get flashDriveTitle;

  /// No description provided for @booksPdfTitle.
  ///
  /// In en, this message translates to:
  /// **'Supported Books'**
  String get booksPdfTitle;

  /// No description provided for @sheperdVoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'صــــوت  الـــراعي'**
  String get sheperdVoiceTitle;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact via WhatsApp'**
  String get contactUs;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get chooseLanguage;

  /// No description provided for @booksCategories.
  ///
  /// In en, this message translates to:
  /// **'Books Categories'**
  String get booksCategories;

  /// No description provided for @activitiesCategories.
  ///
  /// In en, this message translates to:
  /// **'Activities Categories'**
  String get activitiesCategories;

  /// No description provided for @moviesCategories.
  ///
  /// In en, this message translates to:
  /// **'Movies Categories'**
  String get moviesCategories;

  /// No description provided for @filmHint.
  ///
  /// In en, this message translates to:
  /// **'To watch and download the movie on Youtube, press on the movie\'s name'**
  String get filmHint;

  /// No description provided for @usbExplanation.
  ///
  /// In en, this message translates to:
  /// **'An idea about delivering the lesson'**
  String get usbExplanation;

  /// No description provided for @usbContent.
  ///
  /// In en, this message translates to:
  /// **'Download 80 Lessons'**
  String get usbContent;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}

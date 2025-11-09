import 'package:flutter/cupertino.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Images {
  static const String _path = 'assets/images';
  static const String _jpg = 'jpg';
  static const String _svg = 'svg';

  static final Image homeBackground =
      Image.asset('$_path/home_background.$_jpg');
  static const String homeBackgroundPath = '$_path/home_background.$_jpg';

  static final Widget activityIcon =
      SvgPicture.asset('$_path/activity_icon.$_svg');
  static final Widget audioIcon = SvgPicture.asset('$_path/audio_icon.$_svg');
  static final Widget booksIcon = SvgPicture.asset('$_path/books_icon.$_svg');
  static final Widget filmsIcon = SvgPicture.asset('$_path/films_icon.$_svg');
  static final Widget musicIcon = SvgPicture.asset('$_path/music_icon.$_svg');
  static final Widget popeIcon = SvgPicture.asset('$_path/pope_icon.$_svg');
  static final Widget usbIcon = Image.asset('$_path/usb_icon.png');
  static final Widget whatsappIcon = Image.asset('$_path/whatsapp_icon.png');
  static final Widget dollarIcon = SvgPicture.asset('$_path/dollar_icon.$_svg');
  static final Widget multipleBooksIcon = SvgPicture.asset('$_path/multiple_books_icon.$_svg');

  // Headers
  static final Widget audioHeader = SvgPicture.asset('$_path/audio_header.$_svg');
  static final Widget filmsHeader = Image.asset('$_path/films_header.png');
  static final Widget musicHeader = Image.asset('$_path/music_header.png');
  static final Widget booksHeader = Image.asset('$_path/books_header.png');
  static final Widget activitiesHeader =
      Image.asset('$_path/activities_header.png');
  static final Widget popeHeader = Image.asset('$_path/pope_header.svg');
  static final Widget usbHeader = Image.asset('$_path/usb_header.png');

  // Categories
  static final Widget bookItemCategory =
      SvgPicture.asset('$_path/book_category.$_svg');
  static final Widget activityItemCategory =
      SvgPicture.asset('$_path/activity_category.$_svg');
  static final Widget filmsCategoryHeader =
      Image.asset('$_path/films_category_header.png');
}

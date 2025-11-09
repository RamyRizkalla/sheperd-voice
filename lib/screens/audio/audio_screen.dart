// dart
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../global/constants/color_constants.dart';
import '../../global/constants/image_constants.dart';
import '../../l10n/app_localizations.dart';
import '../../models/item_response.dart';
import '../../models/module_name.dart';
import '../../network/api_client.dart';
import '../shared/details_screen.dart';

class AudioScreen extends StatefulWidget {
  const AudioScreen({Key? key}) : super(key: key);

  @override
  State<AudioScreen> createState() => _AudioScreenState();
}

class _AudioScreenState extends State<AudioScreen> {
  String? _selectedId;
  String? _playingId;
  bool _isPlaying = false;
  final TextEditingController _searchController = TextEditingController();

  late final AudioPlayer _player;

  @override
  void initState() {
    super.initState();
    _player = AudioPlayer();
    // keep UI in sync with player state
    _player.playerStateStream.listen((playerState) {
      final playing = playerState.playing;
      final processing = playerState.processingState;
      setState(() {
        _isPlaying = playing;
        // if playback finished, clear playing id
        if (processing == ProcessingState.completed) {
          _playingId = null;
          _player.stop();
        }
      });
    });
  }

  Future<void> _togglePlay(String id) async {
    if (_playingId == id) {
      // toggle play/pause
      if (_player.playing) {
        await _player.pause();
      } else {
        await _player.play();
      }
    } else {
      // start a new track
      _playingId = id;
      try {
        await _player.setUrl(APIClient.shared.downloadPath(id: id));
        await _player.play();
      } catch (e) {
        // handle load/play errors quietly
        _playingId = null;
      }
    }
    setState(() {}); // update UI
  }

  void _select(String id) {
    setState(() {
      _selectedId = id;
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _player.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return DetailsWidget(
      module: ModuleName.audio,
      icon: Images.audioIcon,
      headerImage: Images.audioHeader,
      headerTitle: AppLocalizations.of(context)!.audioStoriesTitle,
      apiCall: ({required page}) {
        return APIClient.shared.getAudios(
          page: page,
        );
      },
      themeColor: ColorConstants.darkRed,
      onPressed: (item) {
        ItemResponse audioItem = item as ItemResponse;
        _select(audioItem.id);
        _togglePlay(audioItem.id);
      },
      onIconChanged: (item) {
        ItemResponse audioItem = item as ItemResponse;
        final isSelected = audioItem.id == _selectedId;
        final isPlaying = audioItem.id == _playingId && _isPlaying;
        return Icon(
          isSelected
              ? (isPlaying ? Icons.pause_circle_filled : Icons.play_circle_fill)
              : Icons.play_circle_fill,
          size: 32,
        );
      },
    );
  }
}
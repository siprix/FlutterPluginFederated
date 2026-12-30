// ignore_for_file: constant_identifier_names, non_constant_identifier_names

import 'package:siprix_voip_sdk_platform_interface/siprix_voip_sdk_platform_interface.dart';
import 'package:flutter/services.dart';

import 'subscriptions_model.dart';
import 'accounts_model.dart';
import 'network_model.dart';
import 'calls_model.dart';

/// Helper class for managing audio/video devices
class MediaDevice {
  MediaDevice([this.index=0]);
  String  name="";
  String  guid="";
  bool isSelected=false;
  final int index;

  bool fromMap(Map<dynamic, dynamic> argsMap) {
    int argsCounter=0;
    argsMap.forEach((key, value) {
      if((key == SiprixVoipSdkPlatform.kArgDvcName)&&(value is String)) { name = value; argsCounter+=1; }
      if((key == SiprixVoipSdkPlatform.kArgDvcGuid)&&(value is String)) { guid = value; argsCounter+=1; }
      if((key == SiprixVoipSdkPlatform.kArgDvcIsSel)&&(value is bool))  { isSelected = value; }
    });
    return (argsCounter==2);
  }
}

//-//////////////////////////////////////////////////////////////////////////
//-Listeners using by models

/// Account state listener, usign by 'AccountsModel'
class AccStateListener {
  AccStateListener({required this.regStateChanged});
  ///Triggered by library when account's state changed
  void Function(int accId, RegState state, String response) regStateChanged;
}

/// Subscription state listener, usign by 'SubscriptionsModel'
class SubscrStateListener {
  SubscrStateListener({required this.subscrStateChanged});
  void Function(int subscrId, SubscriptionState state, String response) subscrStateChanged;
}

/// Network state listener, usign by 'NetworkModel'
class NetStateListener {
  NetStateListener({required this.networkStateChanged});
  void Function(String name, NetState state) networkStateChanged;
}

/// Call state listener, usign by 'CallsModel'
class CallStateListener {
  CallStateListener({this.proceeding, this.incoming, this.incomingPush, this.acceptNotif,
    this.connected, this.terminated, this.dtmfReceived, this.updated, this.held,
    this.transferred, this.redirected, this.videoUpgraded, this.videoUpgradeRequested,
    this.muted, this.answered, this.syncState, this.switched, this.playerStateChanged});

  ///Triggered by library when changed player state in specific call
  void Function(int playerId, PlayerState s)? playerStateChanged;
  ///Triggered by library when it makes outgoing call and received 1xx response.
  void Function(int callId, String response)?  proceeding;
  ///Triggered by library when received incoming call (SIP INVITE request)
  void Function(int callId, int accId, bool withVideo, String from, String to)? incoming;
  ///Triggered by library when received remote push notification (iOS only)
  void Function(String callkit_CallUUID, Map<String, dynamic> pushPayload)? incomingPush;
  ///Triggered by library when call accepted by tap on notification (Android only)
  void Function(int callId, bool withVideo)? acceptNotif;
  ///Triggered by library when call successfully connected (received/sent 200 OK response on the SIP INVITE request/response).
  void Function(int callId, String from, String to, bool withVideo)? connected;
  ///Triggered by library when call terminated.
  void Function(int callId, int statusCode)? terminated;
  ///Triggered by library when received response on the previously sent REFER request (or timeout expired).
  void Function(int callId, int statusCode)? transferred;
  ///Triggered by library when received redirect request from remote side (remote side transfers call to new destination).
  void Function(int origCallId, int relatedCallId, String referTo)? redirected;
  ///Triggered by library when remote side requested to start send/receive video and request accepted.
  void Function(int callId, bool withVideo)? videoUpgraded;
  ///Triggered by library when remote side requested to start send/receive video
  void Function(int callId)? videoUpgradeRequested;
  ///Triggered by library when received DTMF tone from remote side.
  void Function(int callId, int tone)? dtmfReceived;
  ///Triggered by library when local or remote side has put call on hold
  void Function(int callId, HoldState)? held;
  ///Triggered by library when call has been muted by CallKit (iOS only)
  void Function(int callId, bool mute)? muted;
  ///Triggered by library when call has been answered by CallKit, but SIP hasn't received yet (iOS only)
  void Function(String callUuid)? answered;
  ///Triggered by library from 'onAttachedToActivity'
  void Function(Map<String, dynamic> argsMap)? syncState;
  ///Triggered by library when new call gives audio focus
  void Function(int callId)? switched;
  ///Triggered by library when received re-Invite request from remote side
  void Function(int callId)? updated;
}

/// Messages state listener, usign by 'MessagesModel'
class MessagesStateListener {
  MessagesStateListener({required this.incoming, required this.sentState});
  ///Triggered by library when received confirmation on sent message or expired timeout
  void Function(int messageId, bool success, String response) sentState;
  ///Triggered by library when new text message received
  void Function(int messageId, int accountId, String from, String body) incoming;
}

/// Sip notify listener, allows detect SIP NOTIFY events
class SipNotifyListener {
  SipNotifyListener({required this.notifyReceived});
  ///Triggered by library when SIP NOTIFY received
  void Function(int accId, String hdrEvent, String body)  notifyReceived;
}

/// Vu meter listener, allows detect mic/spk levels
class VuMeterListener {
  VuMeterListener({required this.vu});
  ///Triggered by library 10 times per sec, provided mic/spk volume level in range [0..9]
  void Function(int micLevel, int spkLevel) vu;
}

/// Devices state listener, usign by 'DevicesModel'
class DevicesStateListener {
  DevicesStateListener({required this.devicesChanged});
  void Function() devicesChanged;
}

/// Trial mode listener, usign by 'LogsModel'
class TrialModeListener {
  TrialModeListener({required this.notified});
  void Function() notified;
}

/// LogUpload Listener listener, handles OnLogUpload events
class LogUploadListener {
  LogUploadListener({required this.uploaded});
  void Function(bool sucess, String response) uploaded;
}

/// Inteface of the log model, allows others models to display debug output
abstract interface class ILogsModel {
  void print(String s);
}

/// Inteface of the accounts model, allows others models to resolve accountUri from Id and vice versa
abstract interface class IAccountsModel {
  ///Get accountUri by its id
  String getUri(int accId);
  ///Get accountId by its uri
  int getAccId(String uri);
  ///Returns true if account with specified id enabled secure media
  bool hasSecureMedia(int accId);
  ///Returns true if account with specified id has 'upgradeToVideo' set to 'RecvOnly'
  bool isUpgradeToVideoModeRecvOnly(String uri);
  ///Refresh registration of the all accounts
  void refreshRegistration();
}

enum CxCallEndedReason {
  endedLocally(0), failed(1), remoteEnded(2), unanswered(3), answeredElsewhere(4), declinedElsewhere(5);
  final int value;
  const CxCallEndedReason(this.value);
}

/// Root of the library implementation
class SiprixVoipSdk {
  ///Log level constants
  static const int kLogLevelStack   = 0;
  static const int kLogLevelDebug   = 1;
  static const int kLogLevelInfo    = 2;
  static const int kLogLevelWarning = 3;
  static const int kLogLevelError   = 4;
  static const int kLogLevelNone    = 5;

  ///Sip transport constants
  static const int kSipTransportUdp = 0;
  static const int kSipTransportTcp = 1;
  static const int kSipTransportTls = 2;

  ///Secure media constants
  static const int kSecureMediaDisabled = 0;
  static const int kSecureMediaSdesSrtp = 1;
  static const int kSecureMediaDtlsSrtp = 2;

  ///Account registration state constants
  static const int kRegStateSuccess = 0;
  static const int kRegStateFailed  = 1;
  static const int kRegStateRemoved = 2;
  static const int kRegStateInProgress = 3;

  ///Subscription state constants
  static const int kSubscrStateCreated = 0;
  static const int kSubscrStateUpdated = 1;
  static const int kSubscrStateDestroyed = 2;

  ///Network state constants
  static const int kNetStateLost     = 0;
  static const int kNetStateRestored = 1;
  static const int kNetStateSwitched = 2;

  ///Player state constants
  static const int kPlayerStateStarted = 0;
  static const int kPlayerStateStopped = 1;
  static const int kPlayerStateFailed  = 2;

  ///Audio codec constants
  static const int kAudioCodecOpus  = 65;
  static const int kAudioCodecISAC16= 66;
  static const int kAudioCodecISAC32= 67;
  static const int kAudioCodecG722  = 68;
  static const int kAudioCodecILBC  = 69;
  static const int kAudioCodecPCMU  = 70;
  static const int kAudioCodecPCMA  = 71;
  static const int kAudioCodecDTMF  = 72;
  static const int kAudioCodecCN    = 73;
  static const int kAudioCodecG729  = 74;

  ///Video codec constants
  static const int kVideoCodecH264  = 80;
  static const int kVideoCodecVP8   = 81;
  static const int kVideoCodecVP9   = 82;
  static const int kVideoCodecAV1   = 83;
  static const int kVideoCodecH264_PM0 = 84;

  ///DTMF method constants
  static const int kDtmfMethodRtp  = 0;
  static const int kDtmfMethodInfo = 1;

  ///Hold state constants
  static const int kHoldStateNone   = 0;
  static const int kHoldStateLocal  = 1;
  static const int kHoldStateRemote = 2;
  static const int kHoldStateLocalAndRemote = 3;

  ///Upgrade to video mode  constants
  static const int kUpgradeToVideoSendRecv = 0;
  static const int kUpgradeToVideoRecvOnly = 1;
  static const int kUpgradeToVideoInactive = 2;
  static const int kUpgradeToVideoManual   = 3;

  ///Error codes constants
  static const int eOK = 0;
  static const int eDuplicateAccount=-1021;
  static const int eSubscrAlreadyExist=-1083;

  ///Special callId used for creating renderer of the local camera
  static const int kLocalVideoCallId=0;

  //-//////////////////////////////////////////////////////////////////////////////////////
  //-Channel and instance implementation

  static final SiprixVoipSdk _instance = SiprixVoipSdk._internal();
  static  SiprixVoipSdk get instance => _instance;
  factory SiprixVoipSdk() { return _instance; }

  SiprixVoipSdk._internal();

  static SiprixVoipSdkPlatform get _platform => SiprixVoipSdkPlatform.instance;

  ///Network state listener
  NetStateListener? netListener;
  ///Account state listener
  AccStateListener? accListener;
  ///Subscription state listener
  SubscrStateListener? subscrListener;
  ///Call state listener
  CallStateListener? callListener;
  ///Device changes listener
  DevicesStateListener? dvcListener;
  ///Trial mode listenerer
  TrialModeListener? trialListener;
  ///Messages listenerer
  MessagesStateListener? messagesListener;
  ///SipNotify listenerer
  SipNotifyListener? sipNotifyListener;
  ///VuMeter listenerer
  VuMeterListener? vuMeterListener;
  ///LogUpload listenerer
  LogUploadListener? logUploadListener;

  /// Initialize siprix module
  Future<void> initialize(InitData iniData, [ILogsModel? logsModel]) async {
    _platform.setEventsHandler(_eventsHandler);
    String brand = iniData.brandName ?? "Siprix";
    try {
      await _platform.initialize(iniData);
      String verStr = await version() ?? "???";
      //int verCode = await versionCode() ?? 0;
      logsModel?.print('$brand module initialized successfully');
      logsModel?.print('Version: $verStr');
    } on PlatformException catch (err) {
      logsModel?.print('Can\'t initialize $brand module Err: ${err.code} ${err.message}');
    }
  }

  /// UnInitialize siprix module
  void unInitialize([ILogsModel? logsModel]) async {
    try {
      await _platform.unInitialize();
      logsModel?.print('Siprix module uninitialized');
    } on PlatformException catch (err) {
      logsModel?.print('Can\'t uninitilize Siprix module Err: ${err.code} ${err.message}');
    }
  }

  /// Path to the home folder created by library on device
  Future<String?> homeFolder() async {
    return _platform.homeFolder();
  }

  /// Version (build date) of the library
  Future<String?> version() async {
    return _platform.version();
  }

  /// Version code of the library (similar to Android API level)
  Future<int?> versionCode() async {
    return _platform.versionCode();
  }

  /// Initiate upload log file for review by developers. 'description' - use-case explanation
  /// To check the status and get assigned uploadId handle 'onLogUploaded' event
  Future<String?> uploadLogFile(String description) async {
    return _platform.uploadLogFile(description);
  }

  ////////////////////////////////////////////////////////////////////////////////////////
  //Siprix Account methods implementation

  /// Add new account, return unique id assigned by library
  Future<int?> addAccount(AccountModel newAccount) {
    return _platform.addAccount(newAccount);
  }

  /// Update existing account with new attributes
  Future<void> updateAccount(AccountModel updAccount) {
    return _platform.updateAccount(updAccount);
  }

  /// Delete account specified by its id
  Future<void> deleteAccount(int accId) {
    return _platform.deleteAccount(accId);
  }

  /// Unregister account specified by its id
  Future<void> unRegisterAccount(int accId) {
    return _platform.unRegisterAccount(accId);
  }

  /// Reresh registration of account specified by its id
  Future<void> registerAccount(int accId, int expireTime) {
    return _platform.registerAccount(accId, expireTime);
  }

  /// Generate unique instance id. Used as value of AccountModel.instanceId
  Future<String?> genAccInstId() {
    return _platform.genAccInstId();
  }

  //-//////////////////////////////////////////////////////////////////////////////////////

  /// Iniate new outgoing call
  Future<int?> invite(CallDestination destData) {
    return _platform.invite(destData);
  }

  /// Reject incoming call specified by its id, send response with status code
  Future<void> reject(int callId, int statusCode) {
    return _platform.reject(callId, statusCode);
  }

  /// Accept incoming call specified by its id. Use 'withVideo' to set audio-only or video call
  Future<void> accept(int callId, bool withVideo) {
    return _platform.accept(callId, withVideo);
  }

  /// Send DTMF tone to remote side of the specified call
  Future<void> sendDtmf(int callId, String tones, int durationMs, int intertoneGapMs, [int method = kDtmfMethodRtp]) {
    return _platform.sendDtmf(callId, tones, durationMs, intertoneGapMs, method);
  }

  /// End specified call
  Future<void> bye(int callId) {
    return _platform.bye(callId);
  }

  /// Hold/unhold specified call
  Future<void> hold(int callId) {
    return _platform.hold(callId);
  }

  /// Get hold state of the specified call
  Future<int?> getHoldState(int callId) {
    return _platform.getHoldState(callId);
  }

  /// Get value of the SIP header from last received response
  Future<String?> getSipHeader(int callId, String headerName) {
    return _platform.getSipHeader(callId, headerName);
  }

  /// Get call stats as json encoded string
  Future<String?> getStats(int callId) {
    return _platform.getStats(callId);
  }

  /// Mute microphone for the specified call
  Future<void> muteMic(int callId, bool mute) {
    return _platform.muteMic(callId, mute);
  }

  /// Mute camera for the specified call
  Future<void> muteCam(int callId, bool mute) {
    return _platform.muteCam(callId, mute);
  }

  /// Play tone to remote side of the specified call or local speaker (when specified 'callId=0')
  Future<int?> playTone(int callId, String toneType, int durationMs) {
    return _platform.playTone(callId, toneType, durationMs);
  }

  /// Play file to remote side of the specified call or local speaker (when specified 'callId=0')
  Future<int?> playFile(int callId, String pathToMp3File, bool loop) {
    return _platform.playFile(callId, pathToMp3File, loop);
  }

  /// Stop play file
  Future<void> stopPlayFile(int playerId) {
    return _platform.stopPlayFile(playerId);
  }

  /// Start recording sound, received from remote side to specified file
  Future<void> recordFile(int callId, String pathToMp3File) {
    return _platform.recordFile(callId, pathToMp3File);
  }

  /// Stop recording file
  Future<void> stopRecordFile(int callId) {
    return _platform.stopRecordFile(callId);
  }

  /// Make blind transfer of the call to specified extension
  Future<void> transferBlind(int callId, String toExt) {
    return _platform.transferBlind(callId, toExt);
  }

  /// Make attended transfer of the call to specified call
  Future<void> transferAttended(int fromCallId, int toCallId) {
    return _platform.transferAttended(fromCallId, toCallId);
  }

  /// Upgrade audio only call to audio+video
  Future<void> upgradeToVideo(int callId) async {
    return _platform.upgradeToVideo(callId);
  }

  /// Accept requested upgrade of the call's media and specify is allowed to use video
  Future<void> acceptVideoUpgrade(int callId, bool withVideo) async {
    return _platform.acceptVideoUpgrade(callId, withVideo);
  }

  /// Stop playing (mute) ringtone.
  Future<void> stopRingtone() async {
    return _platform.stopRingtone();
  }

  /// Override ringtone file for this particular call.
  Future<void> overrideRingtone(int callId, String ringtoneFile) async {
    return _platform.overrideRingtone(callId, ringtoneFile);
  }

  //-//////////////////////////////////////////////////////////////////////////////////////
  //-Siprix Mixer methods implmentation

  /// Switch to the selected call (sound from microphone is sending to this call and speaker plays sound received from this call)
  Future<void> switchToCall(int callId) {
    return _platform.switchToCall(callId);
  }

  /// Join all calls to conference (configures mixer gains and handles audio streams in way when each call can hear other calls)
  Future<void> makeConference() {
    return _platform.makeConference();
  }

  ////////////////////////////////////////////////////////////////////////////////////////
  //Siprix message

  Future<int?> sendMessage(ISiprixData messageData) {
    return _platform.sendMessage(messageData);
  }

  //-//////////////////////////////////////////////////////////////////////////////////////
  //-Siprix subscriptions

  /// Add new subscription (sends SUBSCRIBE request)
  Future<int?> addSubscription(SubscriptionModel newSubscription) {
    return _platform.addSubscription(newSubscription);
  }

  /// Delete subscription
  Future<void> deleteSubscription(int subscriptionId) {
    return _platform.deleteSubscription(subscriptionId);
  }

  //-//////////////////////////////////////////////////////////////////////////////////////
  //-Siprix Devices methods implementation

  /// Get number of avialable spekaer devices
  Future<int?> getPlayoutDevices() {
    return _platform.getPlayoutDevices();
  }

  /// Get number of avialable microphone devices
  Future<int?> getRecordingDevices() {
    return _platform.getRecordingDevices();
  }

  /// Get number of camera devices
  Future<int?> getVideoDevices() {
    return _platform.getVideoDevices();
  }

  Future<MediaDevice?> _getMediaDevice(int index, String methodName) async {
     try {
      Map<dynamic, dynamic>? argsMap = await _platform.getMediaDevice(index, methodName);
      if(argsMap==null) return null;

      MediaDevice dvc = MediaDevice(index);
      return dvc.fromMap(argsMap) ? dvc : null;
    } on PlatformException catch (err) {
      return Future.error((err.message==null) ? err.code : err.message!);
    }
  }

  /// Get speaker device details by its index
  Future<MediaDevice?> getPlayoutDevice(int index) async {
    return _getMediaDevice(index, SiprixVoipSdkPlatform.kMethodDvcGetPlayout);
  }

  /// Get microphone device details by its index
  Future<MediaDevice?> getRecordingDevice(int index) async {
    return _getMediaDevice(index, SiprixVoipSdkPlatform.kMethodDvcGetRecording);
  }

  /// Get camera details by its index
  Future<MediaDevice?> getVideoDevice(int index) async {
    return _getMediaDevice(index, SiprixVoipSdkPlatform.kMethodDvcGetVideo);
  }

  /// Set speaker device by its index
  Future<void> setPlayoutDevice(int index) {
    return _platform.setPlayoutDevice(index);
  }

  /// Set microphone device by its index
  Future<void> setRecordingDevice(int index) {
    return _platform.setRecordingDevice(index);
  }

  /// Set ringtone device by its index (use playout devices list)
  Future<void> setRingtoneDevice(int index) {
    return _platform.setRingtoneDevice(index);
  }

  /// Get guid of the selected ringtone device
  Future<String?> getSelRingtoneDevice() {
    return _platform.getSelRingtoneDevice();
  }

  /// Get guid of the selected playout device
  Future<String?> getSelPlayoutDevice() {
    return _platform.getSelPlayoutDevice();
  }

  /// Get guid of the selected recording device
  Future<String?> getSelRecordingDevice() {
    return _platform.getSelRecordingDevice();
  }

  /// Set camera device by its index
  Future<void> setVideoDevice(int index) {
    return _platform.setVideoDevice(index);
  }

  /// Set video capturer params (common for all calls)
  Future<void> setVideoParams(VideoData videoData) {
    return _platform.setVideoParams(videoData);
  }

  /// Toggle front/back camera (iOS/Android platfroms only)
  Future<void>? switchCamera() {
    return _platform.switchCamera();
  }

  //-//////////////////////////////////////////////////////////////////////////////////////
  //-Siprix video renderers

  /// Create video renderer
  Future<int?> videoRendererCreate() {
    return _platform.videoRendererCreate();
  }

  /// Set call whose video should be using as source for rendering
  Future<void> videoRendererSetSourceCall(int textureId, int callId) {
    return _platform.videoRendererSetSourceCall(textureId, callId);
  }

  ///Dispose renderer
  Future<void> videoRendererDispose(int textureId) {
    return _platform.videoRendererDispose(textureId);
  }

  //-//////////////////////////////////////////////////////////////////////////////////////
  //-iOS specific implementation

  ///Get PushKit token (iOS only)
  Future<String?>? getPushKitToken() {
    return _platform.getPushKitToken();
  }

  ///Update CallKit call details (app can invoke it twice:
  /// - first when got and extracted some data from push payload and second - when received INVITE and got 'sip_callId')
  Future<void>? updateCallKitCallDetails(String callkit_CallUUID, int? sip_callId,
                      [String? localizedCallerName, String? genericHandle, bool? withVideo]) {
    return _platform.updateCallKitCallDetails(callkit_CallUUID, sip_callId, localizedCallerName, genericHandle, withVideo);
  }

  ///Get CallKit call UUID assigned with SIP callId (iOS only)
  Future<String?>? getCallKitCallUUID(int sip_callId) {
    return _platform.getCallKitCallUUID(sip_callId);
  }

  ///End CallKit call specified by its UUID (Allowed to use only when missed SIP signalling for that call)
  Future<void>? endCallKitCall(String callkit_CallUUID, [CxCallEndedReason reason = CxCallEndedReason.endedLocally]) {
    return _platform.endCallKitCall(callkit_CallUUID, reason.value);
  }


  //-//////////////////////////////////////////////////////////////////////////////////////
  //-Android specific implementation

  ///Set foreground mode of the android service (android only, allows app to stay in background)
  Future<void>? setForegroundMode(bool enabled) {
    return _platform.setForegroundMode(enabled);
  }

  ///Returns true if android service is running in foreground mode
  Future<bool?>? isForegroundMode() {
    return _platform.isForegroundMode();
  }

  ///Provide calls state to the Android's service
  Future<void>? syncCallsState(ISiprixData callsData) {
    return _platform.syncCallsState(callsData);
  }

  //-//////////////////////////////////////////////////////////////////////////////////////
  //-Siprix callbacks handler

  ///Handles signals received from event channel
  Future<void> _eventsHandler(MethodCall methodCall) async {
    //debugPrint('event ${methodCall.method.toString()} ${methodCall.arguments.toString()}');
    if(methodCall.arguments is! Map<dynamic, dynamic>) {
      return;
    }

    Map<dynamic, dynamic> argsMap = methodCall.arguments as Map<dynamic, dynamic>;
    switch(methodCall.method) {
      case SiprixVoipSdkPlatform.kOnAccountRegState  : _onAccountRegState(argsMap);  break;
      case SiprixVoipSdkPlatform.kOnSubscriptionState: _onSubscriptionState(argsMap);break;
      case SiprixVoipSdkPlatform.kOnNetworkState     : _onNetworkState(argsMap);     break;
      case SiprixVoipSdkPlatform.kOnPlayerState      : _onPlayerState(argsMap);      break;

      case SiprixVoipSdkPlatform.kOnPushIncoming     : _onPushIncoming(argsMap);     break;
      case SiprixVoipSdkPlatform.kOnTrialModeNotif   : _onTrialModeNotif(argsMap);   break;
      case SiprixVoipSdkPlatform.kOnDevicesChanged   : _onDevicesChanged(argsMap);   break;

      case SiprixVoipSdkPlatform.kOnCallIncoming     : _onCallIncoming(argsMap);     break;
      case SiprixVoipSdkPlatform.kOnCallAcceptNotif  : _onCallAcceptNotif(argsMap);  break;
      case SiprixVoipSdkPlatform.kOnCallConnected    : _onCallConnected(argsMap);    break;
      case SiprixVoipSdkPlatform.kOnCallTerminated   : _onCallTerminated(argsMap);   break;
      case SiprixVoipSdkPlatform.kOnCallProceeding   : _onCallProceeding(argsMap);   break;
      case SiprixVoipSdkPlatform.kOnCallDtmfReceived : _onCallDtmfReceived(argsMap); break;
      case SiprixVoipSdkPlatform.kOnCallTransferred  : _onCallTransferred(argsMap);  break;
      case SiprixVoipSdkPlatform.kOnCallRedirected   : _onCallRedirected(argsMap);   break;
      case SiprixVoipSdkPlatform.kOnCallVideoUpgraded: _onCallVideoUpgraded(argsMap); break;
      case SiprixVoipSdkPlatform.kOnCallVideoUpgradeRequested: _onCallVideoUpgradeRequested(argsMap); break;
      case SiprixVoipSdkPlatform.kOnCallSwitched     : _onCallSwitched(argsMap);     break;
      case SiprixVoipSdkPlatform.kOnCallUpdated      : _onCallUpdated(argsMap);      break;
      case SiprixVoipSdkPlatform.kOnCallHeld         : _onCallHeld(argsMap);         break;
      case SiprixVoipSdkPlatform.kOnCallKitMuted     : _onCallKitMuted(argsMap);     break;
      case SiprixVoipSdkPlatform.kOnCallKitAnswered  : _onCallKitAnswered(argsMap);  break;
      case SiprixVoipSdkPlatform.kOnCallsSyncState   : _onCallsSyncState(argsMap);   break;

      case SiprixVoipSdkPlatform.kOnMessageSentState : _onMessageSentState(argsMap); break;
      case SiprixVoipSdkPlatform.kOnMessageIncoming  : _onMessageIncoming(argsMap);  break;

      case SiprixVoipSdkPlatform.kOnSipNotify        : _onSipNotify(argsMap);        break;
      case SiprixVoipSdkPlatform.kOnVuMeterLevel     : _onVuMeterLevel(argsMap);     break;
      case SiprixVoipSdkPlatform.kOnLogUploadState   : _onLogUploadState(argsMap);   break;
    }
  }

  T? getValue<T>(String key, Map<dynamic, dynamic> argsMap) {
    final val = argsMap[key];
    return val is T ? val : null;
  }

  void _onAccountRegState(Map<dynamic, dynamic> argsMap) {
    int? accId = getValue<int>(SiprixVoipSdkPlatform.kArgAccId, argsMap);
    int? state = getValue<int>(SiprixVoipSdkPlatform.kRegState, argsMap);
    String? response = getValue<String>(SiprixVoipSdkPlatform.kResponse, argsMap);
    if(accId != null && state != null && response!=null) {
      accListener?.regStateChanged.call(accId, RegState.from(state), response);
    }
  }

  void _onSubscriptionState(Map<dynamic, dynamic> argsMap) {
    int? subscrId = getValue<int>(SiprixVoipSdkPlatform.kArgSubscrId, argsMap);
    int? state = getValue<int>(SiprixVoipSdkPlatform.kSubscrState, argsMap);
    String? response = getValue<String>(SiprixVoipSdkPlatform.kResponse, argsMap);
    if(subscrId != null && state != null && response!=null) {
      subscrListener?.subscrStateChanged.call(subscrId, SubscriptionState.from(state), response);
    }
  }

  void _onNetworkState(Map<dynamic, dynamic> argsMap) {
    String? name = getValue<String>(SiprixVoipSdkPlatform.kArgName, argsMap);
    int? state = getValue<int>(SiprixVoipSdkPlatform.kNetState, argsMap);
    if(name != null && state != null) {
      netListener?.networkStateChanged.call(name, NetState.from(state));
    }
  }

  void _onPlayerState(Map<dynamic, dynamic> argsMap) {
    int? playerId = getValue<int>(SiprixVoipSdkPlatform.kArgPlayerId, argsMap);
    int? state = getValue<int>(SiprixVoipSdkPlatform.kPlayerState, argsMap);
    if(playerId != null && state != null) {
      callListener?.playerStateChanged?.call(playerId, PlayerState.from(state));
    }
  }

  void _onCallProceeding(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    String? response = getValue<String>(SiprixVoipSdkPlatform.kResponse, argsMap);
    if(callId != null && response != null) {
      callListener?.proceeding?.call(callId, response);
    }
  }

  void _onCallTerminated(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    int? statusCode = getValue<int>(SiprixVoipSdkPlatform.kArgStatusCode, argsMap);
    if(callId != null && statusCode != null) {
      callListener?.terminated?.call(callId, statusCode);
    }
  }

  void _onCallConnected(Map<dynamic, dynamic> argsMap) {
    bool? withVideo = getValue<bool>(SiprixVoipSdkPlatform.kArgWithVideo, argsMap);
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    String? from = getValue<String>(SiprixVoipSdkPlatform.kFrom, argsMap);
    String? to = getValue<String>(SiprixVoipSdkPlatform.kTo, argsMap);
    if(withVideo != null && callId != null && from != null && to != null) {
      callListener?.connected?.call(callId, from, to, withVideo);
    }
  }

  void _onCallIncoming(Map<dynamic, dynamic> argsMap) {
    int? accId = getValue<int>(SiprixVoipSdkPlatform.kArgAccId, argsMap);
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    bool? withVideo = getValue<bool>(SiprixVoipSdkPlatform.kArgWithVideo, argsMap);
    String? from = getValue<String>(SiprixVoipSdkPlatform.kFrom, argsMap);
    String? to = getValue<String>(SiprixVoipSdkPlatform.kTo, argsMap);
    if(accId != null && callId != null && withVideo != null && from != null && to != null) {
      callListener?.incoming?.call(callId, accId, withVideo, from, to);
    }
  }

  void _onCallAcceptNotif(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    bool? withVideo = getValue<bool>(SiprixVoipSdkPlatform.kArgWithVideo, argsMap);
    if(callId != null && withVideo != null) {
      callListener?.acceptNotif?.call(callId, withVideo);
    }
  }

  void _onCallDtmfReceived(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    int? tone = getValue<int>(SiprixVoipSdkPlatform.kArgTone, argsMap);
    if(callId != null && tone != null) {
      callListener?.dtmfReceived?.call(callId, tone);
    }
  }

  void _onCallTransferred(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    int? statusCode = getValue<int>(SiprixVoipSdkPlatform.kArgStatusCode, argsMap);
    if(callId != null && statusCode != null) {
      callListener?.transferred?.call(callId, statusCode);
    }
  }

  void _onCallVideoUpgraded(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    bool? withVideo = getValue<bool>(SiprixVoipSdkPlatform.kArgWithVideo, argsMap);
    if(callId != null && withVideo != null) {
      callListener?.videoUpgraded?.call(callId, withVideo);
    }
  }

  void _onCallVideoUpgradeRequested(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    if(callId != null) {
      callListener?.videoUpgradeRequested?.call(callId);
    }
  }

  void _onCallRedirected(Map<dynamic, dynamic> argsMap) {
    int? origCallId    = getValue<int>(SiprixVoipSdkPlatform.kArgFromCallId, argsMap);
    int? relatedCallId = getValue<int>(SiprixVoipSdkPlatform.kArgToCallId, argsMap);
    String? referTo    = getValue<String>(SiprixVoipSdkPlatform.kArgToExt, argsMap);
    if(origCallId!=null && relatedCallId!=null && referTo!=null) {
      callListener?.redirected?.call(origCallId, relatedCallId, referTo);
    }
  }

  void _onCallUpdated(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    if(callId!=null) {
      callListener?.updated?.call(callId);
    }
  }

  void _onCallHeld(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    int? state = getValue<int>(SiprixVoipSdkPlatform.kHoldState, argsMap);
    if(callId!=null && state!=null) {
      callListener?.held?.call(callId, HoldState.from(state));
    }
  }

  void _onCallKitMuted(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    bool? mute = getValue<bool>(SiprixVoipSdkPlatform.kArgMute, argsMap);
    if(callId!=null && mute!=null) {
      callListener?.muted?.call(callId, mute);
    }
  }

  void _onCallKitAnswered(Map<dynamic, dynamic> argsMap) {
    String? callUUID = getValue<String>(SiprixVoipSdkPlatform.kArgCallKitUuid, argsMap);
    if(callUUID != null) {
      callListener?.answered?.call(callUUID);
    }
  }

  void _onCallsSyncState(Map<dynamic, dynamic> argsMap) {
    callListener?.syncState?.call(Map<String, dynamic>.from(argsMap));
  }

  void _onCallSwitched(Map<dynamic, dynamic> argsMap) {
    int? callId = getValue<int>(SiprixVoipSdkPlatform.kArgCallId, argsMap);
    if(callId != null) {
      callListener?.switched?.call(callId);
    }
  }

  void _onPushIncoming(Map<dynamic, dynamic> argsMap) {
    String? callUUID = getValue<String>(SiprixVoipSdkPlatform.kArgCallKitUuid, argsMap);
    Map? pushPayload = getValue<Map>(SiprixVoipSdkPlatform.kArgPushPayload, argsMap);
    if(callUUID != null && pushPayload != null) {
      callListener?.incomingPush?.call(callUUID, Map<String, dynamic>.from(pushPayload));
    }
  }

  void _onMessageSentState(Map<dynamic, dynamic> argsMap) {
    int? messageId = getValue<int>(SiprixVoipSdkPlatform.kArgMsgId, argsMap);
    bool? success = getValue<bool>(SiprixVoipSdkPlatform.kSuccess, argsMap);
    String? response = getValue<String>(SiprixVoipSdkPlatform.kResponse, argsMap);
    if(messageId!=null && success!=null && response!=null) {
      messagesListener?.sentState.call(messageId, success, response);
    }
  }

  void _onMessageIncoming(Map<dynamic, dynamic> argsMap) {
    int? messageId = getValue<int>(SiprixVoipSdkPlatform.kArgMsgId, argsMap);
    int? accId   = getValue<int>(SiprixVoipSdkPlatform.kArgAccId, argsMap);
    String? from = getValue<String>(SiprixVoipSdkPlatform.kFrom, argsMap);
    String? body = getValue<String>(SiprixVoipSdkPlatform.kBody, argsMap);
    if(messageId!=null && accId!=null && from!=null && body!=null) {
      messagesListener?.incoming.call(messageId, accId, from, body);
    }
  }

  void _onDevicesChanged(Map<dynamic, dynamic> argsMap) {
    dvcListener?.devicesChanged.call();
  }

  void _onTrialModeNotif(Map<dynamic, dynamic> argsMap) {
    trialListener?.notified.call();
  }

  void _onSipNotify(Map<dynamic, dynamic> argsMap) {
    int? accId = getValue<int>(SiprixVoipSdkPlatform.kArgAccId, argsMap);
    String? hdrEvent = getValue<String>(SiprixVoipSdkPlatform.kEvent, argsMap);
    String? body = getValue<String>(SiprixVoipSdkPlatform.kBody, argsMap);
    if(accId!=null && hdrEvent!=null && body!=null) {
      sipNotifyListener?.notifyReceived.call(accId, hdrEvent, body);
    }
  }

  void _onVuMeterLevel(Map<dynamic, dynamic> argsMap) {
    int? micLevel = getValue<int>(SiprixVoipSdkPlatform.kMicLevel, argsMap);
    int? spkLevel = getValue<int>(SiprixVoipSdkPlatform.kSpkLevel, argsMap);
    if(micLevel!=null && spkLevel!=null) {
      vuMeterListener?.vu.call(micLevel, spkLevel);
    }
  }

  void _onLogUploadState(Map<dynamic, dynamic> argsMap) {
    bool? success = getValue<bool>(SiprixVoipSdkPlatform.kSuccess, argsMap);
    String? response = getValue<String>(SiprixVoipSdkPlatform.kResponse, argsMap);
    if(success!=null && response!=null) {
      logUploadListener?.uploaded.call(success, response);
    }
  }

}//SiprixVoipSdk

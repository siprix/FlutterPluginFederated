## 1.1.9
 - Fixed bug with switching playback-ringer devices
 - Modified 'Dvc_SetPlayoutDevice' to don't toggle device when ringtone is playing
 - Modified 'Account_Update' to trigger brand new REGISTER request, which includes account changes
 - Updated internal 'makeNetworksSwitch' to prevent sending multiple REGISTER requests
 - Fixed handling account's option 'RegRetryTime'
   //2026.12.30

## 1.1.8
 - Fixed potential crash on cleanup or refresh subscriptions
   //2026.12.12

## 1.1.7
 - Updated handling audio devices changes. 
   Now SDK remembers guid of the device, selected by the app, and switches to that device when it become available
 - Added ability to delete subscriptions which belongs to the account which is deleting
 - Fixed potential crash on updating subscriptions when app wakeups 
   //2026.12.11

## 1.1.6
 - Fixed potential crash on handling multiple offers with SDP
 - Fixed bug with destroying registration by F timer after transport has been re-created
 - Fixed handling 481 response on the SUBCSRIBE request (re-create subscription even if response doesn't contain 'Expire' header)
 - Windows: fixed handling network changes when machine wakeups after sleep
 - Added ability to specify REGISTER request body and content type ('acc.body', 'acc.mimeSubType' properties)
 - Added ability to use external audio processing module (ini.extApmModule)
   //2026.11.27

## 1.1.5
 - Fixed bug which prevented adding multiple accounts/calls in the trial version (introduced by 1.1.4)
   //2026.10.31

## 1.1.4
 - Updated internal mixer impl (could cause sound artifacts when SDK hosts conference call)
 - Windows, MacOS, Linux: Added new method 'Call_OverrideRingtone' (ability to play different ringtone for the selected call)
 - Added ability to send DTMF in the early-media state.
   //2026.10.24

## 1.1.3
 - Windows, MacOS: Added ability to set RingtoneDevice (methods 'Dvc_SetRingtoneDevice'/'Dvc_GetSelRingtoneDevice')
 - Added ability to set TLS CA cert as string. 
   App can hardcode PEM file content and set it as argument of 'Acc_SetTranspTlsCaCert(, cert)', which is easier than manage file resource.
 - Updated play/record files impl
   - search/put file in/to home folder if specified only name
   - trigger 'OnPlayerState' when call ended and file player has been running
   - properly handle unicode file names for Windows
   //2026.10.02

## 1.1.1
 - Added new event 'onCallUpdated', triggered when received reINVITE or UPDATE request
 - Addew new account property 'retryTime' 
 - Modified 'retryAfter' impl for updating subscriptions (prevents forever loop when connection can't be established)
   //2026.09.20

## 1.1.0
 - Updated handling transport errors
 - Modified triggering registration events (now triggered after each dialog with server)
 - Modified verify TLS cert with support wildcard and SAN
 - Windows: added ability to handle power notifications (refresh registration on resume)
 - Windows: created ARM64 build. Available by separate request.
   //2026.09.05

## 1.0.42
 - Added new method 'Acc_SetTranspTlsClientCert', 
   allows to specify client's cert/key files for mutual TLS client authentication
 - Made deprecated method 'Ini_SetTlsVerifyServer', use only 'Acc_SetTranspTlsCaCert'
 - Added new codec 'H264_PM0' - allows to enable H264 with 'packetization-mode=0'
 - Added 'concealedSamples' to call stats (samples which were lost or arrived too late to be played out)
 - Flutter: added new ini setting 'dnsServers'
 - Flutter: added new account setting 'preferIPv6'
   //2026.08.16

## 1.0.41
- Improved implementation which renegotiates calls when network state changed
- Modified code of closing TCP(TLS) connections, now lib uses RST, which allows to avoid TIME_WAIT state
- Fixed bug with ability to mute camera by the side, which upgraded call to video
- Fixed bug with deleting transport when delete account
- Added ability to periodically print call stats to log (each 20sec when set 'debug' log level)
- Windows: Added ability to work with audio devices which supports only 192kHz sample rate
- Windows: Added new API method 'Dvc_IsSelected', returns true when guid argument matches system's default or manually selected microphone or speaker
  When changed system default or list of audio devices lib triggers OnDevicesAudioChanged
  //2026.07.25

## 1.0.40
- Updated recorder implementation
  = Fixed bug with resampling which happens when app started recording just after call start
  = Set bitrate 128kbps
  //2026.06.20

## 1.0.39
- Added selected codec details to the call stats data returned by `Call_GetStats`
- Fixed bug with audio mixer (remote clients joined into conference can't hear each other when using different codecs)
  //2026.05.29

## 1.0.38
- Fixed restoring media streams after hold longer than 30sec
- Allowed to delete account when it has subscriptions
  //2026.05.08

## 1.0.37
- Fixed decoding H264 bitstream contaning SPS/PPS as separate packets with marker flags
  //2026.04.18

## 1.0.24
- Fixed parsing SDP with wrong attributes order, which could cause to lose codecs settings
- Filter out special characters from the 'brandName'
  //2026.03.29

## 1.0.23
- Fixed bug with losing mute state when switch between calls or make conference
- Improved handling RtcpMux/BUNDLE options when ICE enabled
- Fixed triggering 'OnPlayerState' event
- Added ability to set brandName in the 'msid' SDP attribute
  //2026.03.18

## 1.0.22
- Windows: Fixed handling homeFolder with Unicode symbols
- Windows: Added ability to detect default audio device changes and automatically switch audio during a call
- Added ability to retrieve last received SIP message when call terminated
- Added ability to end call when it's waiting on Re-Invite response
- Don't update registration when it's failed on TCP connection closed by remote side
- Redesigned deleting subscriptions (after receive confirmation from remote side)
- Added ability to set ContentType for Message requests
- Added new exampe app with single model for easy start (https://github.com/siprix/SampleFlutter)
  //2026.02.25

## 1.0.21
- Added new method 'PlayTone' and ability to play files/tones to local speaker even where there is no call
- Redesigned internal mixer impl to avoid sound artifacts when SDK hosts conference call
- Added ability to send SIP responses back to sender
- Added ability to create few subscriptions for the same ext@account with different events
- Added ability to set body for SUBSCRIBE request
- Fixed handling SDP with enabled 'rtcp-mux'
  //2025.12.19

## 1.0.20
- Fixed sound artifacts which could appear when SDK hosts conference call
- Added ability to skip registration request when SDK has been succfully registered less than 1sec ago
  //2025.12.05

## 1.0.19
- Updated upgradeToVideo implementation. Added new mode 'manual'
- Added new event 'onCallVideoUpgradeRequested'
  Triggered when specified 'acc.upgradeToVideo=manual' and remote side requests to add video
- Added new method 'acceptVideoUpgrade'
  App has invoke it from 'onCallVideoUpgradeRequested' event handler
  //2025.11.16

## 1.0.18
- Added new setting 'acc.upgradeToVideo' and event 'onCallVideoUpgraded'
  //2025.11.07

## 1.0.17
- Added new setting 'ini.enableVUmeter' and event 'onVuMeterLevel'
  Allow display mic/spkr volume level indicator
- Added new setting 'ini.enableAes128Sha32'
  Enable using aes128_sha1_32 SRTP crypto cipher
- Added new event 'onSipNotify'
  Triggered when received SIP NOTIFY message. Allow handle voicemail (Message Waiting) notifications
- Added new method 'getStats(callId)'
  Returns call statistics details as string in json format
- Fixed handling H264 packetization settings
  //2025.11.03

## 1.0.16
- Added new method 'UpgradeToVideo'
- Fixed handling case when call started with video on hold
  //2025.09.29

## 1.0.15
- Fixed remote hold detection (when all media lines are sendonly or inactive)
- Modified handling 'sips' scheme (put 'sips' to Contact header)
- Added new method 'WriteLog', and integrated it in the iOS/Android flutter plugins
- Updated 'SiprixVideoRenderer::onResize' callback in Flutter wrapper;
- Modifed 'unInitialize' implementation in the Flutter plugins
  //2025.09.14

## 1.0.14
- Added G729 codec support
- Fixed handling connection candidates of inactive media lines
- Added fallback to first available H264 codec when baseline profile missed
  //2025.08.31

## 1.0.13
- Improved detection of the avialability IPv4/IPv6 interfaces
- Updated previous fix, which reduces delay on collecting candidates
- Added fix for H264 profile-level-id negotiation
  //2025.08.24

## 1.0.12
- Fixed crash on ios/macos when license string is empty
- Added fix which prevents long delay on collecting candidates when enabled STUN
- Added handler for case when connection can't be created because of wrong STUN/TURN address
- Added new option 'ini.transpForceIPv4'
  //2025.08.16

## 1.0.11
- Prevent potential crash on hold when call initiated as video/fixed handling Hold events
- Fixed bug which prevents adding multiple TLS transports
- Fixed TURN address resolution
- 'OnMessageIncoming' API update (added messageId arg)
  //2025.08.09

## 1.0.10
- Added new account properties 'stunServer','turnServer'
- Added new ini property 'VideoCallEnabled'
- Added new video data property 'Rotation'
- Fixed handling ACK/SDP response (missed 'onCallConnected' event)
- Fixed potential crash when received SIP MESSAGE without body
  //2025.07.31

## 1.0.9
- Added new method 'stopRingtone'
- Fixed build error, caused by previous update
  //2025.06.04

## 1.0.8
- Windows: Fixed plugin build error, caused by last update

## 1.0.7
- Fixed bug with find local account which matches received SIP request
- Added new option 'iceEnabled'
- Windows: Fixed bug with detecting is IPv4 available

## 1.0.6
- Improved CallRecording (capture local+remote sound, use mp3 encoder, write mono or stereo)
- Added new ini properties 'recordStereo', 'useDnsSrv'

## 1.0.5
- Fixed bug with sending statusCode in the 'onTerminated' callback
- Added ability to switch calls automatically after call un-held, connected

## 1.0.4
- Added new ini property 'UnregOnDestroy'

## 1.0.3
- Added ability to send and receive text messages (SIP MESSAGE request)
- Added ability to override DisplayName in outgoing call (method 'Dest_SetDisplayName')
- Added ability to handle received MediaControlEvent 'picture_fast_update'
- Fixed bug in 'RewriteContactIp' option implementation when TCP/TLS transport is using
- Fixed parsing RTCP FB parameters of video in SDP

## 1.0.2 * 
* Fixed handling case when app adds duplicate subscription.
* Now library raises error 'ESubscrAlreadyExist' and also returns existing subscrId

## 1.0.1
* Added new ini property 'brandName'
* Enabled ability to make attended transfer when call on hold

## 1.0.0

* Initial release. 
* Contains implementation based on method channels.

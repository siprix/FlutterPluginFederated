## 1.1.9
 - Modified 'Account_Update' to trigger brand new REGISTER request, which includes account changes
 - Updated internal 'makeNetworksSwitch' to prevent sending multiple REGISTER requests
 - Fixed handling account's option 'RegRetryTime'
   //2026.12.30

## 1.1.8
 - Fixed potential crash on cleanup or refresh subscriptions
   //2026.12.12

## 1.1.7
 - Added ability to delete subscriptions which belongs to the account which is deleting
 - Fixed potential crash on updating subscriptions when app wakeups 
   //2026.12.11

## 1.1.6
 - Fixed potential crash on handling multiple offers with SDP
 - Fixed bug with destroying registration by F timer after transport has been re-created
 - Fixed handling 481 response on the SUBCSRIBE request (re-create subscription even if response doesn't contain 'Expire' header)
 - Added ability to specify REGISTER request body and content type ('acc.body', 'acc.mimeSubType' properties)
 - Added ability to use external audio processing module (ini.extApmModule)
   //2026.11.27

## 1.1.5
 - Fixed bug which prevented adding multiple accounts/calls in the trial version (introduced by 1.1.4)
   //2026.10.31

## 1.1.4
 - Updated internal mixer impl (could cause sound artifacts when SDK hosts conference call)
 - Added ability to send DTMF in the early-media state.
   //2026.10.24

## 1.1.3
 - Added ability to set TLS CA cert as string. 
   App can hardcode PEM file content and set it as argument of 'Acc_SetTranspTlsCaCert(, cert)', which is easier than manage file resource.
 - Updated play/record files impl
   - search/put file in/to home folder if specified only name
   - trigger 'OnPlayerState' when call ended and file player has been running
   - properly handle unicode file names for Windows
 - Added ability to upload log files (method 'Module_UploadLogFile' and event 'OnLogUploadState')
   //2026.10.02

## 1.1.1
 - Added new event 'onCallUpdated', triggered when received reINVITE or UPDATE request
 - Addew new account property 'retryTime' 
 - Modified 'retryAfter' impl for updating subscriptions (prevents forever loop when connection can't be established)
 - Android: Migrate to build.gradle.kts; upgrade to Gradle 9.
   //2026.09.20

## 1.1.0
 - Android: renamed 'org.webrtc' classes to 'com.siprix.webrtc'
    which prevents conflicts with flutter_webrtc, livekit_client and other libraries.
 - Android: fixed crash on invoke 'setEnableVideoCall'
 - Updated handling transport errors
 - Modified triggering registration events (now triggered after each dialog with server)
 - Modified verify TLS cert with support wildcard and SAN
   //2026.09.05

## 1.0.42
 - Added new method 'Acc_SetTranspTlsClientCert', 
   allows to specify client's cert/key files for mutual TLS client authentication
 - Made deprecated method 'Ini_SetTlsVerifyServer', use only 'Acc_SetTranspTlsCaCert'
 - Added new codec 'H264_PM0' - allows to enable H264 with 'packetization-mode=0'
 - Added 'concealedSamples' to call stats (samples which were lost or arrived too late to be played out)
 - Flutter: added new ini setting 'dnsServers'
 - Flutter: added new account setting 'preferIPv6'
 - Flutter.Android: added new ini setting 'useProximity'
   //2026.08.16

## 1.0.41
- Improved implementation which renegotiates calls when network state changed
- Modified code of closing TCP(TLS) connections, now lib uses RST, which allows to avoid TIME_WAIT state
- Fixed bug with ability to mute camera by the side, which upgraded call to video
- Fixed bug with deleting transport when delete account
- Added ability to periodically print call stats to log (each 20sec when set 'debug' log level)
- Android: Added ability to handle 'ConnectivityManager.NetworkCallback::onLost' and report network lost more precisely
- Android: Improved detection 464XLAT support. Added ability to wait a bit longer and check does IPv4 interface become available
- Android, Linux: Set TCP socket option TCP_USER_TIMEOUT with value 15sec, which allows to detect losing TCP/TLS connection much faster
  //2026.07.25

## 1.0.40
- Updated recorder implementation
  = Fixed bug with resampling which happens when app started recording just after call start
  = Set bitrate 128kbps
- Fixed 'Call_UpgradeToVideo' (start video capturer when upgrade accepted/requested by remote side)
- Added new setting `iniData.use16kHzAudio` (forces using 16kHz sample rate for audio)
- Added ability to report current audio device
  //2026.06.20

## 1.0.39
- Added selected codec details to the call stats data returned by `Call_GetStats`
- Fixed bug with audio mixer (remote clients joined into conference can't hear each other when using different codecs)
- Added new option 'triggerOnIncomingCallByNotifOnly'. Trigger 'onIncomingCall' event only when user taps notification
  //2026.05.29

## 1.0.38
- Fixed restoring media streams after hold longer than 30sec
- Allowed to delete account when it has subscriptions
- Android Flutter: Redesigned video rendering using SurfaceProducer
  //2026.05.08

## 1.0.37
- Fixed decoding H264 bitstream contaning SPS/PPS as separate packets with marker flags
- Android Flutter: Added ability to handle call events in the own service class
  //2026.04.18

## 1.0.29
- Fixed parsing SDP with wrong attributes order, which could cause to lose codecs settings
- Filter out special characters from the 'brandName'
- Android Flutter: Added ongoing call notification
- Android Flutter: Updated notifications using CallStyle/MessagingStyle and separate channels
- Android Flutter: Redesigned Activity's lock screen visibility (enable only when call present)
  //2026.03.29

## 1.0.28
- Fixed bug with losing mute state when switch between calls or make conference
- Improved handling RtcpMux/BUNDLE options when ICE enabled
- Fixed triggering 'OnPlayerState' event
- Added ability to set brandName in the 'msid' SDP attribute
- Android Flutter: Added ability to sync calls state when Activity destroyed during the call
- Android Flutter: Fixed potential exception on display incoming call notification
  //2026.03.18

## 1.0.27
- Added ability to retrieve last received SIP message when call terminated
- Added ability to end call when it's waiting on Re-Invite response
- Don't update registration when it's failed on TCP connection closed by remote side
- Redesigned deleting subscriptions (after receive confirmation from remote side)
- Android: added ability to request full screen intent permission
- Added ability to set ContentType for Message requests
- Added new exampe app with single model for easy start (https://github.com/siprix/SampleFlutter)
  //2026.02.25

## 1.0.26
- Added new method 'PlayTone' and ability to play files/tones to local speaker even where there is no call
- Redesigned internal mixer impl to avoid sound artifacts when SDK hosts conference call
- Added ability to send SIP responses back to sender
- Added ability to create few subscriptions for the same ext@account with different events
- Added ability to set body for SUBSCRIBE request
- Fixed handling SDP with enabled 'rtcp-mux'
- Fixed potential security exception on handling reject call notification
  //2025.12.19

## 1.0.25
- Fixed sound artifacts which could appear when SDK hosts conference call
- Added ability to skip registration request when SDK has been succfully registered less than 1sec ago
- Android: Use Bluetooth as default device when it present
- Android: Added fallback to default ringtone
  Redesigned CallNotif service impl
  //2025.12.05

## 1.0.24
- Updated upgradeToVideo implementation. Added new mode 'manual'
- Added new event 'onCallVideoUpgradeRequested'
  Triggered when specified 'acc.upgradeToVideo=manual' and remote side requests to add video
- Added new method 'acceptVideoUpgrade'
  App has invoke it from 'onCallVideoUpgradeRequested' event handler
- Android: Added ability to disable displaying activity on lock screen by adding to manifest
  `<meta-data android:name="com.siprix.DontShowWhenLocked" android:value="true" />`
  //2025.11.16

## 1.0.23
- Added new setting 'acc.upgradeToVideo' and event 'onCallVideoUpgraded'
  //2025.11.07

## 1.0.22
- Added new setting 'ini.enableVUmeter' and event 'onVuMeterLevel'
  Allow display mic/spkr volume level indicator
- Added new setting 'ini.enableAes128Sha32'
  Enable using aes128_sha1_32 SRTP crypto cipher
- Added new event 'onSipNotify'
  Triggered when received SIP NOTIFY message. Allow handle voicemail (Message Waiting) notifications
- Added new method 'getStats(callId)'
  Returns call statistics details as string in json format
- Fixed handling H264 packetization settings
- Android: Fixed potential crash when app uses TLS transport and switches between networks
  //2025.11.03

## 1.0.21
- Added new method 'UpgradeToVideo'
- Fixed handling case when call started with video on hold
- iOS/Android: Fixed handling device rotation on capturing video
- iOS/Android: Added new method 'SwitchCamera' 
  //2025.09.29

## 1.0.20
- Fixes related to 16K page size support
  //2025.09.20

## 1.0.19
- Fixed remote hold detection (when all media lines are sendonly or inactive)
- Modified handling 'sips' scheme (put 'sips' to Contact header)
- iOS: Added ability to activate audio session manually (when push notification not received)
- iOS: Modified internal video rendering implementation
- iOS: Fixed ability to use jpeg image instead of camera
- iOS: Added new method 'getCallKitCallUUID'
- Android: added ability to skip permissions request
- Added new method 'WriteLog', and integrated it in the iOS/Android flutter plugins
- Updated 'SiprixVideoRenderer::onResize' callback in Flutter wrapper;
- Modifed 'unInitialize' implementation in the Flutter plugins
  //2025.09.14

## 1.0.18
- Added G729 codec support
- Fixed handling connection candidates of inactive media lines
- Added fallback to first available H264 codec when baseline profile missed
  //2025.08.31

## 1.0.17
- Improved detection of the avialability IPv4/IPv6 interfaces
- Updated previous fix, which reduces delay on collecting candidates
- Added fix for H264 profile-level-id negotiation
  //2025.08.24

## 1.0.16
- Fixed crash on ios/macos when license string is empty
- Added fix which prevents long delay on collecting candidates when enabled STUN
- Added handler for case when connection can't be created because of wrong STUN/TURN address
- Added new option 'ini.transpForceIPv4'
  //2025.08.16

## 1.0.15
- Prevent potential crash on hold when call initiated as video/fixed handling Hold events
- Fixed bug which prevents adding multiple TLS transports
- Fixed TURN address resolution
- 'OnMessageIncoming' API update (added messageId arg)
- Added 16K page size support
- Added ability to display notification when message received
- Fixed bug with select audio device on tabled without earpice
  //2025.08.09

## 1.0.14
- Added new account properties 'stunServer','turnServer'
- Added new ini property 'VideoCallEnabled'
- Added new video data property 'Rotation'
- Fixed handling ACK/SDP response (missed 'onCallConnected' event)
- Fixed potential crash when received SIP MESSAGE without body
  //2025.07.31

## 1.0.13
- Added new method 'stopRingtone'
- Added new option 'listenVolChange'
  //2025.06.04

## 1.0.12
- Modified foreground service type (allows to access microphone Android 15 when app is in background)

## 1.0.11
- Fixed bug with find local account which matches received SIP request
- Added new option 'iceEnabled'
- Added ability to request 'USE_FULL_SCREEN_INTENT' permission, when it's declared in app's manifest

## 1.0.10
- Improved CallRecording (capture local+remote sound, use mp3 encoder, write mono or stereo)
- Added new ini properties 'recordStereo', 'useDnsSrv'
- Fixed bug which prevents stop foreground service after re-create Activity
- Fixed crash when library instance has been destroyed and re-initialized in the same process
- Fixed crash on create service and resolve app name

## 1.0.9
- Fixed bug with sending statusCode in the 'onTerminated' callback
- Added ability to switch calls automatically after call un-held, connected

## 1.0.8
- Added new ini property 'UnregOnDestroy'
- Set compileSdk version to 35
- Notifications:
  * Set notification style 'CallStyle.forIncomingCall' on devices with SDK_INT>=31
  * Added ability to set notification icon in app resources
  * Added ability to customize notification using own native class
- Permissions:
  * Request permission 'BLUETOOTH_CONNECT' in runtime, prevent crash when it missed
  * Request camera permission only when manifest contains it
- Fix vibrate in background

## 1.0.7
- Updated SiprixRinger implementation (don't set audioManager mode; modified vibraror)

## 1.0.6
- Added ability to send and receive text messages (SIP MESSAGE request)
- Added ability to override DisplayName in outgoing call (method 'Dest_SetDisplayName')
- Added ability to handle received MediaControlEvent 'picture_fast_update'
- Fixed bug in 'RewriteContactIp' option implementation when TCP/TLS transport is using
- Fixed parsing RTCP FB parameters of video in SDP
- Android: updated permissions request functionality
- Android: added ability to switch camera by invoke 'setVideoDevice(0)'

## 1.0.5
* Send call incoming/accepts events to the app only after sync accounts
  (happens when activity destroyed, but service continues running and received new call)

## 1.0.4
* Fixed potential crash when app switched between networks 

## 1.0.3
* Added ability to handle AirPlaneMode ON/OFF
* Fixes related to handle networks switching; 

## 1.0.2 * 
* Fixed handling case when app adds duplicate subscription.
* Now library raises error 'ESubscrAlreadyExist' and also returns existing subscrId

## 1.0.1
* Added new ini property 'brandName'
* Enabled ability to make attended transfer when call on hold

## 1.0.0
* Initial release. 
* Contains implementation based on method channels.

## 1.0.16
- Added new event 'OnCallKitAnswered'
- Added argument 'reason' to 'endCallKitCall';
  //2026.11.27

## 1.0.15
- Added new method 'overrideRingtone'
  //2026.10.12

## 1.0.14
- Added new method 'setRingtoneDevice'
  //2026.09.30

## 1.0.13
- Added new method 'uploadLogFile' 
- Added new events 'onCallUpdated', 'onLogUploadState'
  //2026.09.20

## 1.0.12
- Added new method 'syncCallsState' 
- Added new events 'onCallKitMuted', 'onCallsSyncState'
  //2026.03.18

## 1.0.11
- Added new method 'playTone'
  //2025.12.19

## 1.0.10
- Added new event 'onCallVideoUpgradeRequested'
- Added new method 'acceptVideoUpgrade'
- Added new method 'endCallKitCall'
  //2025.11.16

## 1.0.9
- Added new event 'onCallVideoUpgraded'
  //2025.11.07

## 1.0.8
- Added new event 'onVuMeterLevel'
- Added new event 'onSipNotify'
- Added new method 'getStats(callId)'
  //2025.11.03

## 1.0.7
- Added new method 'UpgradeToVideo'
- Added new method 'SwitchCamera' 
  //2025.09.29

## 1.0.6
- Added new method 'getCallKitCallUUID'
- Fixed arguments in method 'unInitialize'
  //2025.09.14

## 1.0.5
* Added new method:
  - stopRingtone
  //2025.06.04

## 1.0.4
* experimental changes

## 1.0.3
* experimental changes

## 1.0.2
* Added new events:
  - OnPushIncoming
  - OnMessageSentState
  - OnMessageIncoming
* Added new methods:
  - sendMessage
  - getPushKitToken
  - updateCallKitCallDetails

## 1.0.1
* Fixed wrong argument of method 'updateAccount'

## 1.0.0

* Initial release.
* Contains implementation based on method channels.

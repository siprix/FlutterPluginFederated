import Flutter
import UIKit
import CallKit
import PushKit
import siprix

////////////////////////////////////////////////////////////////////////////////////////
//Method and argument names constants

private let kBadArgumentsError          = "Bad argument. Map with fields expected"
private let kModuleNotInitializedError  = "Siprix module has not initialized yet"

private let kChannelName                = "siprix_voip_sdk"

private let kMethodModuleInitialize     = "Module_Initialize"
private let kMethodModuleUnInitialize   = "Module_UnInitialize"
private let kMethodModuleHomeFolder     = "Module_HomeFolder"
private let kMethodModuleVersionCode    = "Module_VersionCode"
private let kMethodModuleVersion        = "Module_Version"
private let kMethodModuleUploadLog      = "Module_UploadLogFile";

private let kMethodAccountAdd           = "Account_Add"
private let kMethodAccountUpdate        = "Account_Update"
private let kMethodAccountRegister      = "Account_Register"
private let kMethodAccountUnregister    = "Account_Unregister"
private let kMethodAccountDelete        = "Account_Delete"
private let kMethodAccountGenInstId     = "Account_GenInstId"

private let kMethodCallInvite           = "Call_Invite"
private let kMethodCallReject           = "Call_Reject"
private let kMethodCallAccept           = "Call_Accept"
private let kMethodCallHold             = "Call_Hold"
private let kMethodCallGetHoldState     = "Call_GetHoldState"
private let kMethodCallGetSipHeader     = "Call_GetSipHeader";
private let kMethodCallGetStats         = "Call_GetStats";
private let kMethodCallMuteMic          = "Call_MuteMic"
private let kMethodCallMuteCam          = "Call_MuteCam"
private let kMethodCallSendDtmf         = "Call_SendDtmf"
private let kMethodCallPlayTone         = "Call_PlayTone"
private let kMethodCallPlayFile         = "Call_PlayFile"
private let kMethodCallStopPlayFile     = "Call_StopPlayFile"
private let kMethodCallRecordFile       = "Call_RecordFile"
private let kMethodCallStopRecordFile   = "Call_StopRecordFile"
private let kMethodCallTransferBlind    = "Call_TransferBlind"
private let kMethodCallTransferAttended = "Call_TransferAttended"
private let kMethodCallUpgradeToVideo   = "Call_UpgradeToVideo"
private let kMethodCallAcceptVideoUpgrade = "Call_AcceptVideoUpgrade"
private let kMethodCallStopRingtone     = "Call_StopRingtone"
private let kMethodCallBye              = "Call_Bye"

private let kMethodMixerSwitchToCall   = "Mixer_SwitchToCall"
private let kMethodMixerMakeConference = "Mixer_MakeConference"

private let kMethodMessageSend         = "Message_Send"

private let kMethodSubscriptionAdd     = "Subscription_Add"
private let kMethodSubscriptionDelete  = "Subscription_Delete"

private let kMethodDvcGetPushKitToken  = "Dvc_GetPushKitToken"
private let kMethodDvcUpdCallKitDetails = "Dvc_UpdCallKitDetails"
private let kMethodDvcGetCallKitUUID   = "Dvc_GetCallKitUUID"
private let kMethodDvcEndCallKitCall   = "Dvc_EndCallKitCall"

private let kMethodDvcGetPlayoutNumber = "Dvc_GetPlayoutDevices"
private let kMethodDvcGetRecordNumber  = "Dvc_GetRecordingDevices"
private let kMethodDvcGetVideoNumber   = "Dvc_GetVideoDevices"
private let kMethodDvcGetPlayout       = "Dvc_GetPlayoutDevice"
private let kMethodDvcGetRecording     = "Dvc_GetRecordingDevice"
private let kMethodDvcGetVideo         = "Dvc_GetVideoDevice"
private let kMethodDvcGetSelPlayout    = "Dvc_GetSelPlayout"
private let kMethodDvcGetSelRecording  = "Dvc_GetSelRecording"
private let kMethodDvcGetSelRingtone   = "Dvc_GetSelRingtone"

private let kMethodDvcSetRingtone      = "Dvc_SetRingtoneDevice"
private let kMethodDvcSetPlayout       = "Dvc_SetPlayoutDevice"
private let kMethodDvcSetRecording     = "Dvc_SetRecordingDevice"
private let kMethodDvcSetVideo         = "Dvc_SetVideoDevice"
private let kMethodDvcSetVideoParams   = "Dvc_SetVideoParams"
private let kMethodDvcSwitchCamera     = "Dvc_SwitchCamera"

private let kMethodVideoRendererCreate = "Video_RendererCreate"
private let kMethodVideoRendererSetSrc = "Video_RendererSetSrc"
private let kMethodVideoRendererDispose = "Video_RendererDispose"

private let kOnPushIncoming     = "OnPushIncoming"
private let kOnTrialModeNotif   = "OnTrialModeNotif"
private let kOnDevicesChanged   = "OnDevicesChanged"
private let kOnAccountRegState  = "OnAccountRegState"
private let kOnSubscriptionState = "OnSubscriptionState"
private let kOnNetworkState     = "OnNetworkState"
private let kOnPlayerState      = "OnPlayerState"
private let kOnRingerState      = "OnRingerState"
private let kOnCallProceeding   = "OnCallProceeding"
private let kOnCallTerminated   = "OnCallTerminated"
private let kOnCallConnected    = "OnCallConnected"
private let kOnCallIncoming     = "OnCallIncoming"
private let kOnCallDtmfReceived = "OnCallDtmfReceived"
private let kOnCallTransferred  = "OnCallTransferred"
private let kOnCallRedirected   = "OnCallRedirected"
private let kOnCallVideoUpgraded = "OnCallVideoUpgraded"
private let kOnCallVideoUpgradeRequested = "OnCallVideoUpgradeRequested"
private let kOnCallSwitched     = "OnCallSwitched"
private let kOnCallHeld         = "OnCallHeld"
private let kOnCallUpdated      = "OnCallUpdated"
private let kOnCallKitMuted     = "OnCallKitMuted"
private let kOnCallKitAnswered  = "OnCallKitAnswered"

private let kOnMessageSentState = "OnMessageSentState"
private let kOnMessageIncoming  = "OnMessageIncoming"

private let kOnSipNotify        = "OnSipNotify"
private let kOnVuMeterLevel     = "OnVuMeterLevel"
private let kOnLogUploadState   = "OnLogUploadState"

private let kArgVideoTextureId  = "videoTextureId"

private let kArgStatusCode = "statusCode"
private let kArgExpireTime = "expireTime"
private let kArgWithVideo  = "withVideo"
private let kArgDurationMs  = "durationMs"

private let kArgDvcIndex = "dvcIndex"
private let kArgDvcName  = "dvcName"
private let kArgDvcGuid  = "dvcGuid"
private let kArgDvcIsSel = "dvcIsSel"

private let kArgCallId     = "callId"
private let kArgFromCallId = "fromCallId"
private let kArgToCallId   = "toCallId"
private let kArgToExt      = "toExt"

private let kArgCallKitUuid = "callKitUuid"
private let kArgPushPayload = "pushPayload"
private let kArgPushName   = "pushName"
private let kArgPushHandle = "pushHandle"

private let kArgAccId    = "accId"
private let kArgPlayerId = "playerId"
private let kArgSubscrId = "subscrId"
private let kArgMsgId    = "msgId"
private let kRegState    = "regState"
private let kHoldState   = "holdState"
private let kPlayerState = "playerState"
private let kSubscrState = "subscrState"
private let kNetState    = "netState"
private let kResponse    = "response"
private let kSuccess     = "success"

private let kArgName   = "name"
private let kArgTone   = "tone"
private let kFrom      = "from"
private let kTo        = "to"
private let kBody      = "body"
private let kEvent    = "event"
private let kMicLevel = "mic"
private let kSpkLevel = "spk"
private let kArgMute = "mute"


////////////////////////////////////////////////////////////////////////////////////////
//SiprixEventHandler
class SiprixEventHandler : NSObject, SiprixEventDelegate {
    private var _channel : FlutterMethodChannel
    private var _callKitProvider : SiprixCxProvider?
    private var _pushKitDisabled : Bool = true
    private var _ringer : Ringer?

    init(withChannel channel:FlutterMethodChannel) {
        self._channel      = channel
    }
    
    public func setRingTonePath(_ path : String) {
        DispatchQueue.main.async {
            self._ringer?.setRingTonePath(path)
        }
    }
    
    public func configure(_ callKitProvider : SiprixCxProvider?, pushKitProvider : SiprixPushRegistry?) {
        _pushKitDisabled = (pushKitProvider==nil)
        _callKitProvider = callKitProvider
        _ringer = (callKitProvider == nil) ? Ringer() : nil // Create ringer when CallKit disabled
    }
    
    public func didReceiveIncomingPush(_ dictionaryPayload : [AnyHashable : Any], callKit_callUUID: String) {
        var argsMap = [String:Any]()
        argsMap[kArgCallKitUuid] = callKit_callUUID
        argsMap[kArgPushPayload] = dictionaryPayload
        _channel.invokeMethod(kOnPushIncoming, arguments: argsMap)
    }
    
    //////////////////////////////////////////////////////////////////////////
    //Event handlers
    
    public func onTrialModeNotified() {
        DispatchQueue.main.async {
            let argsMap = [String:Any]()
            self._channel.invokeMethod(kOnTrialModeNotif, arguments: argsMap)
        }
    }

    public func onDevicesAudioChanged() {
        DispatchQueue.main.async {
            let argsMap = [String:Any]()
            self._channel.invokeMethod(kOnDevicesChanged, arguments: argsMap)
        }
    }

    public func onAccountRegState(_ accId: Int, regState: RegState, response: String) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgAccId] = accId
            argsMap[kRegState] = regState.rawValue
            argsMap[kResponse] = response
            self._channel.invokeMethod(kOnAccountRegState, arguments: argsMap)
        }
    }
    
    public func onSubscriptionState(_ subscrId: Int, subscrState: SubscrState, response: String) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgSubscrId] = subscrId
            argsMap[kSubscrState] = subscrState.rawValue
            argsMap[kResponse] = response
            self._channel.invokeMethod(kOnSubscriptionState, arguments: argsMap)
        }
    }
    
    public func onNetworkState(_ name: String, netState: NetworkState) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgName] = name
            argsMap[kNetState] = netState.rawValue
            self._channel.invokeMethod(kOnNetworkState, arguments: argsMap)
        }
    }

    public func onPlayerState(_ playerId: Int, playerState: PlayerState) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgPlayerId] = playerId
            argsMap[kPlayerState] = playerState.rawValue
            self._channel.invokeMethod(kOnPlayerState, arguments: argsMap)
        }
    }
    
    public func onRingerState(_ started: Bool) {    
        DispatchQueue.main.async {
            if(started) { self._ringer?.play() }
            else        { self._ringer?.stop() }
        }
    }

    public func onCallProceeding(_ callId: Int, response:String){
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            argsMap[kResponse] = response
            self._channel.invokeMethod(kOnCallProceeding, arguments: argsMap)
            self._callKitProvider?.onSipProceeding(callId)
        }
    }

    public func onCallTerminated(_ callId: Int, statusCode:Int) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            argsMap[kArgStatusCode] = statusCode
            self._channel.invokeMethod(kOnCallTerminated, arguments: argsMap)
            self._callKitProvider?.onSipTerminated(callId)
        }
    }

    public func onCallConnected(_ callId: Int, hdrFrom:String, hdrTo:String, withVideo:Bool) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgWithVideo] = withVideo
            argsMap[kArgCallId] = callId
            argsMap[kFrom] = hdrFrom
            argsMap[kTo] = hdrTo
            self._channel.invokeMethod(kOnCallConnected, arguments: argsMap)
            self._callKitProvider?.onSipConnected(callId, withVideo:withVideo)
        }
    }

    public func onCallIncoming(_ callId:Int, accId:Int, withVideo:Bool, hdrFrom:String, hdrTo:String) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgWithVideo] = withVideo
            argsMap[kArgCallId] = callId
            argsMap[kArgAccId] = accId
            argsMap[kFrom] = hdrFrom
            argsMap[kTo] = hdrTo
            self._channel.invokeMethod(kOnCallIncoming, arguments: argsMap)
            
            if(self._pushKitDisabled) {
                self._callKitProvider?.onSipIncoming(callId, withVideo:withVideo, hdrFrom:hdrFrom, hdrTo:hdrTo)
            }
        }
    }

    public func onCallDtmfReceived(_ callId:Int, tone:Int) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            argsMap[kArgTone] = tone
            self._channel.invokeMethod(kOnCallDtmfReceived, arguments: argsMap)
        }
    }

    public func onCallSwitched(_ callId:Int) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            self._channel.invokeMethod(kOnCallSwitched, arguments: argsMap)
        }
    }
    
    public func onCallTransferred(_ callId:Int, statusCode:Int) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            argsMap[kArgStatusCode] = statusCode
            self._channel.invokeMethod(kOnCallTransferred, arguments: argsMap)
        }
    }

    public func onCallRedirected(_ origCallId: Int, relatedCallId: Int, referTo: String) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgFromCallId] = origCallId
            argsMap[kArgToCallId] = relatedCallId
            argsMap[kArgToExt] = referTo
            self._channel.invokeMethod(kOnCallRedirected, arguments: argsMap)
            self._callKitProvider?.onSipRedirected(origCallId:origCallId, relatedCallId:relatedCallId, referTo:referTo)
        }
    }

    public func onCallVideoUpgraded(_ callId: Int, withVideo:Bool) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            argsMap[kArgWithVideo] = withVideo
            self._channel.invokeMethod(kOnCallVideoUpgraded, arguments: argsMap)
        }
    }

    public func onCallVideoUpgradeRequested(_ callId: Int) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            self._channel.invokeMethod(kOnCallVideoUpgradeRequested, arguments: argsMap)
        }
    }

    public func onCallHeld(_ callId:Int, holdState:HoldState) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            argsMap[kHoldState] = holdState.rawValue
            self._channel.invokeMethod(kOnCallHeld, arguments: argsMap)
        }
    }

    public func onCallUpdated(_ callId: Int) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            self._channel.invokeMethod(kOnCallUpdated, arguments: argsMap)
        }
    }

    public func onMessageSentState(_ messageId:Int, success:Bool, response:String) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgMsgId] = messageId
            argsMap[kSuccess] = success
            argsMap[kResponse] = response
            self._channel.invokeMethod(kOnMessageSentState, arguments: argsMap)
        }
    }

    public func onMessageIncoming(_ messageId:Int, accId:Int, hdrFrom:String, body:String) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgMsgId] = messageId
            argsMap[kArgAccId] = accId
            argsMap[kFrom] = hdrFrom
            argsMap[kBody] = body
            self._channel.invokeMethod(kOnMessageIncoming, arguments: argsMap)
        }
    }

    public func onSipNotify(_ accId:Int, hdrEvent:String, body:String) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgAccId] = accId
            argsMap[kEvent] = hdrEvent
            argsMap[kBody] = body
            self._channel.invokeMethod(kOnSipNotify, arguments: argsMap)
        }
    }

    public func onVuMeterLevel(_ micLevel:Int, spkLevel:Int) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kMicLevel] = micLevel
            argsMap[kSpkLevel] = spkLevel
            self._channel.invokeMethod(kOnVuMeterLevel, arguments: argsMap)
        }
    }

    public func onLogUploadState(_ success:Bool, response:String) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kSuccess] = success
            argsMap[kResponse] = response
            self._channel.invokeMethod(kOnLogUploadState, arguments: argsMap)
        }
    }

    public func onCallKitMuted(_ callId:Int, mute:Bool) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallId] = callId
            argsMap[kArgMute] = mute
            self._channel.invokeMethod(kOnCallKitMuted, arguments: argsMap)
        }
    }

    public func onCallKitAnswered(_ callUuid:UUID) {
        DispatchQueue.main.async {
            var argsMap = [String:Any]()
            argsMap[kArgCallKitUuid] = callUuid.uuidString
            self._channel.invokeMethod(kOnCallKitAnswered, arguments: argsMap)
        }
    }
}

///////////////////////////////////////////////////////////////////////////////////////////////////
///AudioDevices

class AudioDevices {
    private var _eventHandler : SiprixEventHandler?
    private var _isBtConnected: Bool = false
    private var _isHpConnected: Bool = false
    private var _curDevGuid: Devices = .kGuidUndef
    private var _devices: [Devices] = []

    enum Devices : String{
        case kGuidSpeaker="spkr"
        case kGuidEarPiece="earpiece"
        case kGuidBuiltIn="builtin"
        case kGuidHeadphones="hp"
        case kGuidBluetooth="bt"
        case kGuidUndef="undef"
    }

    public func configure(_ eventHandler : SiprixEventHandler) {
        _eventHandler = eventHandler
        _curDevGuid = checkOutputsAndBuildDevicesList(true)
        addObserverForRouteChangeNotification()
    }

    deinit {
        removeObserverRouteChangeNotification()
    }
    func getCount() -> Int {
        return _devices.count
    }
    func getDeviceGuid(_ index: Int) -> Devices {
        return _devices[index]
    }

    func getName(_ guid: Devices) -> String {
        switch(guid) {
        case .kGuidSpeaker:    return "Speaker"
        case .kGuidEarPiece:   return "Earpiece"
        case .kGuidHeadphones: return "Headphones"
        case .kGuidBuiltIn:    return "BuiltIn"
        case .kGuidBluetooth:  return "Bluetooth"
        default:               return "???"
        }
    }
    
    func isSelected(_ guid: Devices) -> Bool {
        return _curDevGuid==guid
    }

    private func checkOutputsAndBuildDevicesList(_ reBuildList:Bool) -> Devices {
        let currentRoute = AVAudioSession.sharedInstance().currentRoute
        let btPorts: [AVAudioSession.Port] = [.bluetoothA2DP, .bluetoothLE, .bluetoothHFP]
        let newBtConnected = currentRoute.outputs.contains { btPorts.contains($0.portType) }
        let newHpConnected = currentRoute.outputs.contains { $0.portType == .headphones}
        let newSpeaker = currentRoute.outputs.contains { $0.portType == .builtInSpeaker}
        //let newEarPiece = currentRoute.outputs.contains { $0.portType == .builtInReceiver}

        //Resolve cur device index
        var newDevGuid : Devices = .kGuidUndef
        if(newBtConnected) { newDevGuid = .kGuidBluetooth }else
        if(newSpeaker)     { newDevGuid = .kGuidSpeaker } else
        if(newHpConnected) { newDevGuid = .kGuidHeadphones }
        else               { newDevGuid = .kGuidEarPiece }

        if(reBuildList) {
            _isBtConnected = newBtConnected
            _isHpConnected = newHpConnected
            
            _devices = [.kGuidSpeaker]
            _devices.append(_isHpConnected ? .kGuidHeadphones : .kGuidEarPiece)
            if(_isBtConnected) { _devices.append(.kGuidBluetooth) }
            //if(_isHpConnected) { _devices.append(.kGuidBuiltIn) }
        }

        var msg = "---handleRouteChange: dev:\(getName(newDevGuid))"//reason:\(reasonName(reason))
        for output in currentRoute.outputs { msg.append(" Out:\(output.portType.rawValue)") }
        for input in currentRoute.inputs   { msg.append(" In:\(input.portType.rawValue)")   }
        print(msg)
        
        return newDevGuid
    }

    @objc private func handleRouteChange(notification: Notification) {
        guard let userInfo = notification.userInfo,
              let reasonValue = userInfo[AVAudioSessionRouteChangeReasonKey] as? UInt,
              let reason = AVAudioSession.RouteChangeReason(rawValue: reasonValue) else { return }

        //Check connected
        let availableChanged = (reason == .newDeviceAvailable)||(reason == .oldDeviceUnavailable)
        let newDevGuid = checkOutputsAndBuildDevicesList(availableChanged)

        //Notify if required
        if(availableChanged || (newDevGuid != _curDevGuid)) {
            _curDevGuid = newDevGuid
            _eventHandler?.onDevicesAudioChanged()
        }
        print("siprix: isBtConnected: \(_isBtConnected) isHpConnected:\(_isHpConnected) curDev:\(_curDevGuid)")
    }
    
    func toggleRoute(_ dvcIndex: Int, _siprixModule : SiprixModule) -> Bool {
        guard dvcIndex >= 0 && dvcIndex < _devices.count else { return false }
        var ret = true
        do {
            let session = AVAudioSession.sharedInstance()
            switch(_devices[dvcIndex]) {
            case .kGuidSpeaker:
                try session.setPreferredInput(session.availableInputs?.first(where: { .builtInMic == $0.portType }))
                try session.overrideOutputAudioPort(.speaker)
                
            case .kGuidHeadphones:
                try session.overrideOutputAudioPort(.none)
                try session.setPreferredInput(session.availableInputs?.first(where: { .headsetMic == $0.portType }))
                
            case .kGuidBluetooth:
                let inPorts:[AVAudioSession.Port] = [.bluetoothA2DP, .bluetoothLE, .bluetoothHFP]
                try session.overrideOutputAudioPort(.none)
                try session.setPreferredInput(session.availableInputs?.first(where: { inPorts.contains($0.portType) }))
                
            case .kGuidEarPiece:     //applyOut=false//return _siprixModule.routeAudioToBuiltIn()
                try session.overrideOutputAudioPort(.none)
                try session.setPreferredInput(session.availableInputs?.first(where: { .builtInMic == $0.portType }))
                
            default:
                break
            }
        } catch {
            print("siprix: Failed to set audio route: \(error)")
            ret = false
        }
        return ret
    }

    private func addObserverForRouteChangeNotification() {
        NotificationCenter.default.addObserver(self,
            selector: #selector(handleRouteChange),
            name: AVAudioSession.routeChangeNotification,
            object: nil
        )
    }
    
    private func removeObserverRouteChangeNotification() {
        NotificationCenter.default.removeObserver(self)
    }
}

///////////////////////////////////////////////////////////////////////////////////////////////////
///Ringer - plays ringtone when CallKit disabled

class Ringer {
    private var _player: AVAudioPlayer?
    private var _ringtonePath: String = ""
    
    public func setRingTonePath(_ path : String) {
        _ringtonePath = path
    }

    deinit {
        if (_player?.isPlaying == true) {
            _player!.stop()
            _player = nil
        }
    }

    private func enableSpeaker(_ enabled: Bool) {
        #if os(iOS)
        let session = AVAudioSession.sharedInstance()
        var options = session.categoryOptions

        if enabled {
            options.insert(AVAudioSession.CategoryOptions.defaultToSpeaker)
        } else {
            options.remove(AVAudioSession.CategoryOptions.defaultToSpeaker)
        }
        do {
            try session.setCategory(AVAudioSession.Category.playAndRecord, options: options)
        } catch {
            print("siprix: Ringer: Can't start ringer: error \(error)")
        }
        #endif
    }

    @discardableResult
    func play() -> Bool {
        if _player == nil {
            let url = URL(fileURLWithPath:_ringtonePath)
            _player = try? AVAudioPlayer(contentsOf: url)
        }
        if let player = _player {
            player.numberOfLoops = -1
            enableSpeaker(true)
            player.play()
            return true
        }
        return false
    }

    @discardableResult
    func stop() -> Bool {
        if (_player?.isPlaying == true) {
            _player?.stop()
            enableSpeaker(false)
        }
        return true
    }
    
}//Ringer

///////////////////////////////////////////////////////////////////////////////////////
//FlutterVideoRenderer

class FlutterVideoRenderer : NSObject, SiprixVideoRendererDelegate, FlutterTexture, FlutterStreamHandler {
    struct EventData {
        var width: Int32 = 0
        var height: Int32 = 0
        var rotation: VideoFrameRotation = .rotation_0
    }
    var _eventData = EventData()
    var _textureRegistry : FlutterTextureRegistry
    var _eventChannel : FlutterEventChannel?
    var _eventSink : FlutterEventSink?
    var _pixelBuffer : CVPixelBuffer? = nil
    var _pixelBufferWidth = 0
    var _pixelBufferHeight = 0
    var _textureId : Int64 = 0
    
    static let kInvalidCallCallId : Int32 = -1
    public var srcCallId : Int32 = kInvalidCallCallId
            
    init(textureRegistry:FlutterTextureRegistry) {
        self._textureRegistry = textureRegistry
    }
    
    deinit {
       // _textureRegistry.unregisterTexture(_textureId)
    }
    
    public func registerTextureAndCreateChannel(binMessenger : FlutterBinaryMessenger) -> Int64 {
        _textureId = _textureRegistry.register(self)
        
        _eventChannel = FlutterEventChannel(name:"Siprix/Texture\(_textureId)", binaryMessenger:binMessenger)
        _eventChannel?.setStreamHandler(self)
        return _textureId
    }
    
    public func onListen(withArguments arguments: Any?, eventSink events: @escaping FlutterEventSink) -> FlutterError? {
        self._eventSink = events
        return nil
    }
       
    public func onCancel(withArguments arguments: Any?) -> FlutterError? {
        self._eventSink = nil
        return nil
    }
    
    func copyPixelBuffer() -> Unmanaged<CVPixelBuffer>? {
      if (_pixelBuffer != nil) {
        return Unmanaged<CVPixelBuffer>.passRetained(_pixelBuffer!)
      }
      return nil
    }

    func copyFrameToCVPixelBuffer(frame : SiprixVideoFrame) {
        if (_pixelBufferWidth != frame.width() || _pixelBufferHeight != frame.height()) {
            _pixelBufferWidth  = Int(frame.width())
            _pixelBufferHeight = Int(frame.height())
            print("siprix: Got new video frame \(_pixelBufferWidth)x\(_pixelBufferHeight) \(frame.rotation()) textureId:\(_textureId)")
            
            let attrs = [kCVPixelBufferCGImageCompatibilityKey: kCFBooleanTrue,
                         kCVPixelBufferCGBitmapContextCompatibilityKey: kCFBooleanTrue,
                         kCVPixelBufferMetalCompatibilityKey: kCFBooleanTrue] as CFDictionary
            
            CVPixelBufferCreate(nil, _pixelBufferWidth, _pixelBufferHeight,
                                kCVPixelFormatType_32BGRA, attrs, &_pixelBuffer)
        }
        
        CVPixelBufferLockBaseAddress(_pixelBuffer!, CVPixelBufferLockFlags(rawValue: 0))
        let bytesPerRow = CVPixelBufferGetBytesPerRow(_pixelBuffer!)
        if let baseAddress = CVPixelBufferGetBaseAddress(_pixelBuffer!) {
            let buf = baseAddress.assumingMemoryBound(to: UInt8.self)
            frame.convert(toARGB: .ARGB, dstBuffer: buf, 
                          dstWidth: frame.width(), dstHeight: frame.height(),
                          dstStride: Int32(bytesPerRow))
        }
        CVPixelBufferUnlockBaseAddress(_pixelBuffer!, CVPixelBufferLockFlags(rawValue: 0))
    }
        
    public func onFrame(_ videoFrame : SiprixVideoFrame) {
        copyFrameToCVPixelBuffer(frame:videoFrame)
        sendEvent(frame:videoFrame)
        DispatchQueue.main.async {
            self._textureRegistry.textureFrameAvailable(self._textureId)
        }
    }
    
    func degrees(_ rotation : VideoFrameRotation) -> Int32 {
        switch(rotation) {
            case VideoFrameRotation.rotation_90: return 90
            case VideoFrameRotation.rotation_180: return 180
            case VideoFrameRotation.rotation_270: return 270
            default: return 0
        }
    }

    func sendEvent(frame : SiprixVideoFrame) {
        if(_eventData.rotation != frame.rotation()) {
            _eventData.rotation = frame.rotation()
            if(_eventSink != nil) {
                var argsMap = [String:Any]()
                argsMap["event"]  = "didTextureChangeRotation"
                argsMap["id"]     = _textureId
                argsMap["rotation"]  = degrees(_eventData.rotation)
                DispatchQueue.main.async {
                    self._eventSink!(argsMap)
                }
            }
        }
        
        if(_eventData.width != frame.width() || _eventData.height != frame.height()) {
            _eventData.width = frame.width()
            _eventData.height = frame.height()
            if(_eventSink != nil) {
                var argsMap = [String:Any]()
                argsMap["event"]  = "didTextureChangeVideoSize"
                argsMap["id"]     = _textureId
                argsMap["width"]  = _eventData.width
                argsMap["height"] = _eventData.height
                DispatchQueue.main.async {
                    self._eventSink!(argsMap)
                }
            }
        }
    }//sendEvent
    
}//FlutterVideoRenderer


////////////////////////////////////////////////////////////////////////////////////////
//SiprixVoipSdkPlugin
public class SiprixVoipSdkPlugin: NSObject, FlutterPlugin {
  typealias ArgsMap = Dictionary<AnyHashable,Any>

    var _siprixModule : SiprixModule
    var _eventHandler : SiprixEventHandler
    var _callKitProvider : SiprixCxProvider?
    var _pushKitProvider : SiprixPushRegistry?
    var _textureRegistry : FlutterTextureRegistry
    var _binMessenger : FlutterBinaryMessenger
    var _renderers = [Int64 : FlutterVideoRenderer]()
    var _devicesList = AudioDevices()
    var _initialized = false

    init(withChannel channel:FlutterMethodChannel, registrar: FlutterPluginRegistrar) {
        self._siprixModule = SiprixModule()
        self._eventHandler = SiprixEventHandler(withChannel:channel)
        self._textureRegistry = registrar.textures()
        self._binMessenger = registrar.messenger()
    }
    
  public static func register(with registrar: FlutterPluginRegistrar) {
    let channel = FlutterMethodChannel(name: kChannelName, binaryMessenger: registrar.messenger())
        
    let instance = SiprixVoipSdkPlugin(withChannel:channel, registrar:registrar)
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(_ call: FlutterMethodCall, result: @escaping FlutterResult) {
    let argsMap = call.arguments as? ArgsMap
    if (argsMap==nil) {
        result(FlutterError(code: "-", message: kBadArgumentsError, details: nil))
        return
    }

    if(_initialized) {
      switch call.method {
        case kMethodModuleInitialize   :  handleModuleInitialize(argsMap!, result:result)
        case kMethodModuleUnInitialize :  handleModuleUnInitialize(argsMap!, result:result)
        case kMethodModuleHomeFolder   :  handleModuleHomeFolder(argsMap!, result:result)
        case kMethodModuleVersionCode  :  handleModuleVersionCode(argsMap!, result:result)
        case kMethodModuleVersion      :  handleModuleVersion(argsMap!, result:result)
        case kMethodModuleUploadLog    :  handleModuleUploadLogFile(argsMap!, result:result)
                
        case kMethodAccountAdd         :  handleAccountAdd(argsMap!, result:result)
        case kMethodAccountUpdate      :  handleAccountUpdate(argsMap!, result:result)
        case kMethodAccountRegister    :  handleAccountRegister(argsMap!, result:result)
        case kMethodAccountUnregister  :  handleAccountUnregister(argsMap!, result:result)
        case kMethodAccountDelete      :  handleAccountDelete(argsMap!, result:result)
        case kMethodAccountGenInstId   :  handleAccountGenInstId(argsMap!, result:result)
                
        case kMethodCallInvite        :   handleCallInvite(argsMap!, result:result)
        case kMethodCallReject        :   handleCallReject(argsMap!, result:result)
        case kMethodCallAccept        :   handleCallAccept(argsMap!, result:result)
        case kMethodCallHold          :   handleCallHold(argsMap!, result:result)
        case kMethodCallGetHoldState  :   handleCallGetHoldState(argsMap!, result:result)
        case kMethodCallGetSipHeader  :   handleCallGetSipHeader(argsMap!, result:result)
        case kMethodCallGetStats      :   handleCallGetStats(argsMap!, result:result)
        case kMethodCallMuteMic       :   handleCallMuteMic(argsMap!, result:result)
        case kMethodCallMuteCam       :   handleCallMuteCam(argsMap!, result:result)
        case kMethodCallSendDtmf      :   handleCallSendDtmf(argsMap!, result:result)
        case kMethodCallPlayTone      :   handleCallPlayTone(argsMap!, result:result)
        case kMethodCallPlayFile      :   handleCallPlayFile(argsMap!, result:result)
        case kMethodCallStopPlayFile  :   handleCallStopPlayFile(argsMap!, result:result)
        case kMethodCallRecordFile     :  handleCallRecordFile(argsMap!, result:result)
        case kMethodCallStopRecordFile :  handleCallStopRecordFile(argsMap!, result:result)
        case kMethodCallTransferBlind  :  handleCallTransferBlind(argsMap!, result:result)
        case kMethodCallTransferAttended : handleCallTransferAttended(argsMap!, result:result)
        case kMethodCallUpgradeToVideo:   handleCallUpgradeToVideo(argsMap!, result:result)
        case kMethodCallAcceptVideoUpgrade: handleCallAcceptVideoUpgrade(argsMap!, result:result)
        case kMethodCallStopRingtone  :   handleCallStopRingtone(argsMap!, result:result)
        case kMethodCallBye :             handleCallBye(argsMap!, result:result)

        case kMethodMixerSwitchToCall   : handleMixerSwitchToCall(argsMap!, result:result)
        case kMethodMixerMakeConference : handleMixerMakeConference(argsMap!, result:result)

        case kMethodMessageSend :          handleMessageSend(argsMap!, result:result)

        case kMethodSubscriptionAdd     : handleSubscriptionAdd(argsMap!, result:result)
        case kMethodSubscriptionDelete  : handleSubscriptionDelete(argsMap!, result:result)

        case kMethodDvcGetPushKitToken  : handleDvcGetPushkitToken(argsMap!, result:result)
        case kMethodDvcUpdCallKitDetails : handleDvcUpdCallKitDetails(argsMap!, result:result)
        case kMethodDvcGetCallKitUUID  :   handleDvcGetCallKitUUID(argsMap!, result:result)
        case kMethodDvcEndCallKitCall  :   handleDvcEndCallKitCall(argsMap!, result:result)

        case kMethodDvcGetPlayoutNumber:   handleDvcGetPlayoutNumber(argsMap!, result:result)
        case kMethodDvcGetRecordNumber :   handleDvcGetRecordNumber(argsMap!, result:result)
        case kMethodDvcGetVideoNumber  :   handleDvcGetVideoNumber(argsMap!, result:result)
        case kMethodDvcGetPlayout      :   handleDvcGetPlayout(argsMap!, result:result)
        case kMethodDvcGetRecording    :   handleDvcGetRecording(argsMap!, result:result)
        case kMethodDvcGetVideo        :   handleDvcGetVideo(argsMap!, result:result)
        case kMethodDvcGetSelPlayout   :   handleDvcGetSelPlayout(argsMap!, result:result)
        case kMethodDvcGetSelRecording :   handleDvcGetSelRecording(argsMap!, result:result)
        case kMethodDvcGetSelRingtone  :   handleDvcGetSelRingtone(argsMap!, result:result)
        case kMethodDvcSetRingtone     :   handleDvcSetRingtone(argsMap!, result:result)
        case kMethodDvcSetPlayout      :   handleDvcSetPlayout(argsMap!, result:result)
        case kMethodDvcSetRecording    :   handleDvcSetRecording(argsMap!, result:result)
        case kMethodDvcSetVideo        :   handleDvcSetVideo(argsMap!, result:result)
        case kMethodDvcSwitchCamera    :   handleDvcSwitchCamera(argsMap!, result:result)
        case kMethodDvcSetVideoParams  :   handleDvcSetVideoParams(argsMap!, result:result)

        case kMethodVideoRendererCreate :  handleVideoRendererCreate(argsMap!, result:result)
        case kMethodVideoRendererSetSrc :  handleVideoRendererSetSrc(argsMap!, result:result)
        case kMethodVideoRendererDispose:  handleVideoRendererDispose(argsMap!, result:result)

        default:      result(FlutterMethodNotImplemented)
      }//switch
   }else{
      if(call.method==kMethodModuleInitialize) { handleModuleInitialize(argsMap!, result:result) }
      else { result(FlutterError(code: "UNAVAILABLE", message:kModuleNotInitializedError, details: nil)) }
   }
  }//handle
        
  deinit {
        _siprixModule.unInitialize()
  }

  func handleModuleInitialize(_ args : ArgsMap, result: @escaping FlutterResult) {
        //Check already initialized
        if (_siprixModule.isInitialized()) {
            _initialized = true
            result("Already initialized")
            return
        }
        
        //Get arguments from map
        let iniData = SiprixIniData()
        
        if let license = args["license"] as? String {
           iniData.license = license }

        if let brandName = args["brandName"] as? String {
           iniData.brandName = brandName }
        
        if let logLevelFile = args["logLevelFile"] as? Int {
           iniData.logLevelFile = NSNumber(value: logLevelFile) }
        
        if let logLevelIde = args["logLevelIde"] as? Int {
           iniData.logLevelIde = NSNumber(value: logLevelIde) }
        
        if let rtpStartPort = args["rtpStartPort"] as? Int {
           iniData.rtpStartPort = NSNumber(value: rtpStartPort) }
        
        if let tlsVerifyServer = args["tlsVerifyServer"] as? Bool {
           iniData.tlsVerifyServer = NSNumber(value: tlsVerifyServer) }
        
        if let singleCallMode = args["singleCallMode"] as? Bool {
           iniData.singleCallMode = NSNumber(value: singleCallMode) }
        
        if let shareUdpTransport = args["shareUdpTransport"] as? Bool {
           iniData.shareUdpTransport = NSNumber(value: shareUdpTransport) }

        if let unregOnDestroy = args["unregOnDestroy"] as? Bool {
           iniData.unregOnDestroy = NSNumber(value: unregOnDestroy) }

        if let useDnsSrv = args["useDnsSrv"] as? Bool {
           iniData.useDnsSrv = NSNumber(value: useDnsSrv) }

        if let dnsServers = args["dnsServers"] as? String {
           iniData.dnsServers = [dnsServers] }

        if let recordStereo = args["recordStereo"] as? Bool {
           iniData.recordStereo = NSNumber(value: recordStereo) }

        if let enableVideoCall = args["enableVideoCall"] as? Bool {
           iniData.enableVideoCall = NSNumber(value: enableVideoCall) }

        if let transpForceIPv4 = args["transpForceIPv4"] as? Bool {
           iniData.transpForceIPv4 = NSNumber(value: transpForceIPv4) }

        if let enableAes128Sha32 = args["enableAes128Sha32"] as? Bool {
           iniData.enableAes128Sha32 = NSNumber(value: enableAes128Sha32) }

        if let enableVUmeter = args["enableVUmeter"] as? Bool {
           iniData.enableVUmeter = NSNumber(value: enableVUmeter) }

        if let extApmModule = args["extApmModule"] as? String {
           iniData.extApmModule = extApmModule }

        let singleCallMode = args["singleCallMode"] as? Bool
        let enablePushKit = args["enablePushKit"] as? Bool
        let enableCallKit = args["enableCallKit"] as? Bool
        let enableCallKitRecents = args["enableCallKitRecents"] as? Bool ?? false
        let enableCallKitMute = args["enableCallKitMute"] as? Bool ?? true
        let reportCallAsVideo = args["enableCallKitReportCallAsVideo"] as? Bool ?? false
      
        let documentsURL = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        iniData.homeFolder = documentsURL.path + "/"

        let err = _siprixModule.initialize(_eventHandler, iniData:iniData)
        _initialized = (err == kErrorCodeEOK)
        
        #if os(iOS) && !targetEnvironment(simulator)
        if((err == kErrorCodeEOK) && (enableCallKit == true)) {
            _callKitProvider = SiprixCxProvider(_siprixModule, eventHandler:_eventHandler,
                                    singleCallMode:(singleCallMode ?? false), includeInRecents:enableCallKitRecents,
                                    allowMuteByCallKit:enableCallKitMute, isEnabledPushKit:(enablePushKit == true),
                                    reportCallAsVideo:reportCallAsVideo)
        }
      
        if((err == kErrorCodeEOK) && (_callKitProvider != nil) && (enablePushKit == true)) {
            _pushKitProvider = SiprixPushRegistry.shared
            _pushKitProvider?.setCallKitProvider(_callKitProvider)
            _siprixModule.writeLog("SiprixPushRegistry: created")
        }
        #endif
      
        _siprixModule.enableCallKit(_callKitProvider != nil)
      
        _eventHandler.configure(_callKitProvider, pushKitProvider:_pushKitProvider)
        _devicesList.configure(_eventHandler)
        
        sendResult(err, result:result)
    }

    func handleModuleUnInitialize(_ args : ArgsMap, result: @escaping FlutterResult) {
        _callKitProvider?.endAllCalls()
        _callKitProvider = nil

        _pushKitProvider?.setCallKitProvider(nil)
        _pushKitProvider = nil

        _eventHandler.configure(nil, pushKitProvider:nil)

        let err = _siprixModule.unInitialize()
        _initialized = false
        sendResult(err, result:result)
    }

    func handleModuleHomeFolder(_ args : ArgsMap, result: @escaping FlutterResult) {
        let path = _siprixModule.homeFolder()
        result(path)
    }

    func handleModuleVersionCode(_ args : ArgsMap, result: @escaping FlutterResult) {
        let versionCode = _siprixModule.versionCode()
        result(versionCode)
    }

    func handleModuleVersion(_ args : ArgsMap, result: @escaping FlutterResult) {
        let version = _siprixModule.version()
        result(version)
    }

    func handleModuleUploadLogFile(_ args : ArgsMap, result: @escaping FlutterResult) {
        let description = args["description"] as? String
        
        if(description != nil) {
            let err = _siprixModule.uploadLogFile(description!)
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    ////////////////////////////////////////////////////////////////////////////////////////
    //Siprix Account methods implementation

    func parseAccData(_ args : ArgsMap) -> SiprixAccData {
        //Get arguments from map
        let accData = SiprixAccData()
        
        if let sipServer = args["sipServer"] as? String {
           accData.sipServer = sipServer }

        if let sipExtension = args["sipExtension"] as? String {
           accData.sipExtension = sipExtension }
        
        if let sipPassword = args["sipPassword"] as? String {
           accData.sipPassword = sipPassword }
        
        if let sipAuthId = args["sipAuthId"] as? String {
           accData.sipAuthId = sipAuthId }
        
        if let sipProxy = args["sipProxy"] as? String {
           accData.sipProxy = sipProxy }
        
        if let displName = args["displName"] as? String {
           accData.displName = displName }

        if let userAgent = args["userAgent"] as? String {
           accData.userAgent = userAgent }
        
        if let expireTime = args["expireTime"] as? Int {
           accData.expireTime = NSNumber(value:expireTime) }
      
        if let transport = args["transport"] as? Int {
           accData.transport = SipTransport(rawValue: transport)! }

        if let port = args["port"] as? Int {
           accData.port = NSNumber(value:port) }

        if let tlsCaCertPath = args["tlsCaCertPath"] as? String {
           accData.tlsCaCertPath = tlsCaCertPath }

        if let tlsUseSipScheme = args["tlsUseSipScheme"] as? Bool {
           accData.tlsUseSipScheme = NSNumber(value:tlsUseSipScheme) }

        if let tlsClientCertPath = args["tlsClientCertPath"] as? String {
           accData.tlsClientCertPath = tlsClientCertPath }

        if let tlsClientKeyPath = args["tlsClientKeyPath"] as? String {
           accData.tlsClientKeyPath = tlsClientKeyPath }

        if let tlsClientKeyPassword = args["tlsClientKeyPassword"] as? String {
           accData.tlsClientKeyPassword = tlsClientKeyPassword }

        if let preferIPv6 = args["preferIPv6"] as? Bool {
           accData.transpPreferIPv6 = NSNumber(value:preferIPv6) }

        if let rtcpMuxEnabled = args["rtcpMuxEnabled"] as? Bool {
           accData.rtcpMuxEnabled = NSNumber(value:rtcpMuxEnabled) }

        if let iceEnabled = args["iceEnabled"] as? Bool {
           accData.iceEnabled = NSNumber(value:iceEnabled) }

        if let instanceId = args["instanceId"] as? String {
           accData.instanceId = instanceId }
        
        if let ringTonePath = args["ringTonePath"] as? String {
           accData.ringTonePath = ringTonePath }

        if let keepAliveTime = args["keepAliveTime"] as? Int {
           accData.keepAliveTime = NSNumber(value:keepAliveTime) }

        if let retryTime = args["retryTime"] as? Int {
           accData.retryTime = NSNumber(value:retryTime) }

        if let rewriteContactIp = args["rewriteContactIp"] as? Bool {
           accData.rewriteContactIp = NSNumber(value: rewriteContactIp) }

        if let verifyIncomingCall = args["verifyIncomingCall"] as? Bool {
           accData.verifyIncomingCall = NSNumber(value: verifyIncomingCall) }

        if let forceSipProxy = args["forceSipProxy"] as? Bool {
           accData.forceSipProxy = NSNumber(value: forceSipProxy) }

        if let secureMedia = args["secureMedia"] as? Int {
           accData.secureMedia = NSNumber(value:secureMedia) }

        if let upgradeToVideo = args["upgradeToVideo"] as? Int {
           accData.upgradeToVideo = NSNumber(value:upgradeToVideo) }

        if let xheaders = args["xheaders"] as? Dictionary<AnyHashable,Any> {
           accData.xheaders = xheaders }

        if let stunServer = args["stunServer"] as? String {
           accData.stunServer = stunServer }

        if let turnServer = args["turnServer"] as? String {
           accData.turnServer = turnServer }

        if let turnUser = args["turnUser"] as? String {
           accData.turnUser = turnUser }

        if let turnPassword = args["turnPassword"] as? String {
           accData.turnPassword = turnPassword }

        if let mimeSubType = args["mimeSubType"] as? String {
           accData.mimeSubtype = mimeSubType }

        if let body = args["body"] as? String {
           accData.body = body }

        if let xContactUriParams = args["xContactUriParams"] as? Dictionary<AnyHashable,Any> {
           accData.xContactUriParams = xContactUriParams }
        
        if let aCodecs = args["aCodecs"] as? [Int] {
           accData.aCodecs = aCodecs }
        
        if let vCodecs = args["vCodecs"] as? [Int] {
           accData.vCodecs = vCodecs }

        return accData
    }
    
    func handleAccountAdd(_ args : ArgsMap, result: @escaping FlutterResult) {
        let accData = parseAccData(args)
        let err = _siprixModule.accountAdd(accData)
        setRingtonePath(err, assetPath:accData.ringTonePath)
        if(err == kErrorCodeEOK){
            result(accData.myAccId)
        }else{
            result(FlutterError(code: String(err), message: _siprixModule.getErrorText(err), details: accData.myAccId))
        }
    }

    func handleAccountUpdate(_ args : ArgsMap, result: @escaping FlutterResult) {
        let accData = parseAccData(args)
        let accId   = args[kArgAccId] as? Int

        if(accId != nil) {
            let err = _siprixModule.accountUpdate(accData, accId:Int32(accId!))
            setRingtonePath(err, assetPath:accData.ringTonePath)
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleAccountRegister(_ args : ArgsMap, result: @escaping FlutterResult) {
        let accId      = args[kArgAccId] as? Int
        let expireTime = args[kArgExpireTime] as? Int

        if((accId != nil) && ( expireTime != nil)) {
            let err = _siprixModule.accountRegister(Int32(accId!), expireTime:Int32(expireTime!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleAccountUnregister(_ args : ArgsMap, result: @escaping FlutterResult) {
        let accId = args[kArgAccId] as? Int

        if(accId != nil) {
            let err = _siprixModule.accountUnRegister(Int32(accId!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleAccountDelete(_ args : ArgsMap, result: @escaping FlutterResult) {
        let accId = args[kArgAccId] as? Int

        if(accId != nil) {
            let err = _siprixModule.accountDelete(Int32(accId!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleAccountGenInstId(_ args : ArgsMap, result: @escaping FlutterResult) {
        let instId = _siprixModule.accountGenInstId()
        result(instId)
    }

    ////////////////////////////////////////////////////////////////////////////////////////
    //Siprix Calls methods implementation

    func handleCallInvite(_ args : ArgsMap, result: @escaping FlutterResult) {
        //Get arguments from map
        let destData = SiprixDestData()
        
        if let toExt = args["extension"] as? String {
            destData.toExt = toExt }
        
        if let fromAccId = args[kArgAccId] as? Int {
            destData.fromAccId = Int32(fromAccId) }
        
        if let inviteTimeout = args["inviteTimeout"] as? Int {
            destData.inviteTimeoutSec = NSNumber(value:inviteTimeout) }
        
        if let withVideo = args[kArgWithVideo] as? Bool {
            destData.withVideo = NSNumber(value: withVideo) }
        
        if let xheaders = args["xheaders"] as? Dictionary<AnyHashable,Any> {
            destData.xheaders = xheaders }
     
        if let displName = args["displName"] as? String {
            destData.displName = displName }
     
        let err = _siprixModule.callInvite(destData)
        if(err == kErrorCodeEOK){
            _callKitProvider?.cxActionNewOutgoingCall(destData)
            result(destData.myCallId)
        }else{
            result(FlutterError(code: String(err), message: _siprixModule.getErrorText(err), details: nil))
        }
    }

    func handleCallReject(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId     = args[kArgCallId] as? Int
        let statusCode = args[kArgStatusCode] as? Int

        if((callId != nil) && ( statusCode != nil)) {
            let err = _siprixModule.callReject(Int32(callId!), statusCode:Int32(statusCode!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleCallAccept(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int
        let withVideo = args[kArgWithVideo] as? Bool

        if((callId == nil)||(withVideo == nil)) {
            sendBadArguments(result:result)
            return
        }

        if(_callKitProvider == nil || !_callKitProvider!.containsCall(callId!)) {
            let err = _siprixModule.callAccept(Int32(callId!), withVideo:withVideo!)
            sendResult(err, result:result)
        }else{
            let err = _callKitProvider!.cxActionAnswer(callId!, withVideo:withVideo!)
            sendResult(err, result:result)
        }
    }

    func handleCallHold(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int

        if(callId == nil) {
            sendBadArguments(result:result)
            return;
        }

        if(_callKitProvider == nil || !_callKitProvider!.containsCall(callId!)) {
            let err = _siprixModule.callHold(Int32(callId!))
            sendResult(err, result:result)
        }else{
            let err = _callKitProvider!.cxActionSetHeld(callId!)
            sendResult(err, result:result)
    }
}

    func handleCallGetHoldState(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int

        if(callId == nil) {
            sendBadArguments(result:result)
            return
        }
        
        let data = SiprixHoldData()
        let err = _siprixModule.callGetHoldState(Int32(callId!), holdState:data)
        if(err == kErrorCodeEOK){
            result(data.holdState.rawValue)
        }else{
            result(FlutterError(code: String(err), message: _siprixModule.getErrorText(err), details: nil))
        }
    }

    func handleCallGetSipHeader(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int
        let hdrName = args["hdrName"] as? String

        if((callId == nil)||(hdrName == nil)) {
            sendBadArguments(result:result)
            return
        }
        
        let hdrVal = _siprixModule.callGetSipHeader(Int32(callId!), hdrName:hdrName!)
        result(hdrVal)
    }

    func handleCallGetStats(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int

        if(callId == nil) {
            sendBadArguments(result:result)
            return
        }
        
        let statsVal = _siprixModule.callGetStats(Int32(callId!))
        result(statsVal)
    }

    func handleCallMuteMic(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int
        let mute   = args[kArgMute] as? Bool

        if((callId == nil)||(mute==nil)) {
            sendBadArguments(result:result)
            return
        }

        if(_callKitProvider == nil || !_callKitProvider!.containsCall(callId!)) {
            let err = _siprixModule.callMuteMic(Int32(callId!), mute:mute!)
            sendResult(err, result:result)
        }else{
            let err = _callKitProvider!.cxActionSetMuted(callId!, muted:mute!);
            sendResult(err, result:result)
        }
    }

    func handleCallMuteCam(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int
        let mute   = args[kArgMute] as? Bool

        if((callId == nil)||(mute==nil)) {
            sendBadArguments(result:result)
            return
        }
        let err = _siprixModule.callMuteCam(Int32(callId!), mute:mute!)
        sendResult(err, result:result)
    }

    func handleCallSendDtmf(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId         = args[kArgCallId] as? Int
        let durationMs     = args[kArgDurationMs] as? Int
        let intertoneGapMs = args["intertoneGapMs"] as? Int
        let method         = args["method"] as? Int
        let dtmfs          = args["dtmfs"] as? String
        
        if((callId == nil)||(durationMs==nil)||(intertoneGapMs==nil)||(dtmfs==nil)||(method==nil)) {
            sendBadArguments(result:result)
            return
        }

        if(_callKitProvider == nil || !_callKitProvider!.containsCall(callId!)) {
           let m = (method! == DtmfMethod.rtp.rawValue) ? DtmfMethod.rtp : DtmfMethod.info
        
           let err = _siprixModule.callSendDtmf(Int32(callId!), dtmfs:dtmfs!,
                                    durationMs:Int32(durationMs!),
                                    intertoneGapMs:Int32(intertoneGapMs!),
                                    method:m)
            sendResult(err, result:result)
        }else {
            let err = _callKitProvider!.cxActionPlayDtmf(callId!, digits:dtmfs!);
            sendResult(err, result:result)
        }
    }

    func handleCallPlayTone(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId     = args[kArgCallId] as? Int
        let toneType   = args["toneType"] as? String
        let durationMs = args[kArgDurationMs] as? Int

        if((callId == nil)||(toneType==nil)||(durationMs==nil)) {
            sendBadArguments(result:result)
            return
        }

        let data = SiprixPlayerData()
        let err = _siprixModule.callPlayTone(Int32(callId!), toneType:toneType!,
                                             durationMs:Int32(durationMs!), playerData:data)
        if(err == kErrorCodeEOK){
            result(data.playerId)
        }else{
            result(FlutterError(code: String(err), message: _siprixModule.getErrorText(err), details: nil))
        }
    }

    func handleCallPlayFile(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId        = args[kArgCallId] as? Int
        let pathToMp3File = args["pathToMp3File"] as? String
        let loop          = args["loop"] as? Bool
        
        if((callId == nil)||(pathToMp3File==nil)||(loop==nil)) {
            sendBadArguments(result:result)
            return
        }
        
        let data = SiprixPlayerData()
        let err = _siprixModule.callPlayFile(Int32(callId!), pathToMp3File:pathToMp3File!, 
                                              loop:loop!, playerData:data)
        if(err == kErrorCodeEOK){
            result(data.playerId)
        }else{
            result(FlutterError(code: String(err), message: _siprixModule.getErrorText(err), details: nil))
        }
    }

    func handleCallStopPlayFile(_ args : ArgsMap, result: @escaping FlutterResult) {
        let playerId = args[kArgPlayerId] as? Int
        
        if(playerId != nil) {
            let err = _siprixModule.callStopPlayFile(Int32(playerId!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleCallRecordFile(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId        = args[kArgCallId] as? Int
        let pathToMp3File = args["pathToMp3File"] as? String
        
        if((callId != nil)||(pathToMp3File != nil)) {
            let err = _siprixModule.callRecordFile(Int32(callId!), pathToMp3File:pathToMp3File!)
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleCallStopRecordFile(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int
        
        if(callId != nil) {
            let err = _siprixModule.callStopRecordFile(Int32(callId!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleCallTransferBlind(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int
        let toExt  = args[kArgToExt] as? String
        
        if((callId != nil) && ( toExt != nil)) {
            let err = _siprixModule.callTransferBlind(Int32(callId!), toExt:toExt!)
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleCallTransferAttended(_ args : ArgsMap, result: @escaping FlutterResult) {
        let fromCallId = args[kArgFromCallId] as? Int
        let toCallId   = args[kArgToCallId] as? Int
        
        if((fromCallId != nil) && ( toCallId != nil)) {
            let err = _siprixModule.callTransferAttended(Int32(fromCallId!), toCallId:Int32(toCallId!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleCallUpgradeToVideo(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int
        
        if(callId != nil) {
            let err = _siprixModule.callUpgrade(toVideo:Int32(callId!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleCallAcceptVideoUpgrade(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int
        let withVideo = args[kArgWithVideo] as? Bool

        if((callId != nil)&&(withVideo != nil)) {
            let err = _siprixModule.callAcceptVideoUpgrade(Int32(callId!), withVideo:withVideo!)
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    func handleCallBye(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int

        if(callId == nil) {
            sendBadArguments(result:result)
            return
        }

        if(_callKitProvider == nil || !_callKitProvider!.containsCall(callId!)) {
            let err = _siprixModule.callBye(Int32(callId!))
            sendResult(err, result:result)
        }else{
            let err = _callKitProvider!.cxActionEndCall(callId!)
            sendResult(err, result:result)
        }
    }
    
    func handleCallStopRingtone(_ args : ArgsMap, result: @escaping FlutterResult) {
        _siprixModule.callStopRingtone()
        result(kErrorCodeEOK)
    }

    ////////////////////////////////////////////////////////////////////////////////////////
    //Siprix Mixer methods implementation

    func handleMixerSwitchToCall(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId = args[kArgCallId] as? Int

        if(_callKitProvider == nil || !_callKitProvider!.containsCall(callId!) || !_callKitProvider!.contains2Calls()) {
            let err = _siprixModule.mixerSwitchCall(Int32(callId!))
            sendResult(err, result:result)
        }else{
            let err = _callKitProvider!.cxActionSwitchToCall(callId!)
            sendResult(err, result:result)
        }
    }

    func handleMixerMakeConference(_ args : ArgsMap, result: @escaping FlutterResult) {
        if(_callKitProvider == nil || !_callKitProvider!.contains2Calls()) {
            let err = _siprixModule.mixerMakeConference()
            sendResult(err, result:result)
        }else{
            let err = _callKitProvider!.cxActionGroupCall()
            sendResult(err, result:result)
        }
    }

    ////////////////////////////////////////////////////////////////////////////////////////
    //Siprix messages

    func handleMessageSend(_ args : ArgsMap, result: @escaping FlutterResult) {
        //Get arguments from map
        let msgData = SiprixMsgData()
        
        if let toExt = args["extension"] as? String {
           msgData.toExt = toExt }
        
        if let fromAccId = args[kArgAccId] as? Int {
           msgData.fromAccId = Int32(fromAccId) }

        if let contentType = args["contentType"] as? String {
            msgData.contentType = contentType }

        if let body = args[kBody] as? String {
            msgData.body = body }

        let err = _siprixModule.messageSend(msgData)
        if(err == kErrorCodeEOK){
            result(msgData.myMessageId)
        }else{
            result(FlutterError(code: String(err), message: _siprixModule.getErrorText(err), details: nil))
        }
    }

    ////////////////////////////////////////////////////////////////////////////////////////
    //Siprix subscriptions

    func handleSubscriptionAdd(_ args : ArgsMap, result: @escaping FlutterResult) {
        //Get arguments from map
        let subscrData = SiprixSubscrData()
        
        if let toExt = args["extension"] as? String {
           subscrData.toExt = toExt }
        
        if let fromAccId = args[kArgAccId] as? Int {
           subscrData.fromAccId = Int32(fromAccId) }

        if let expireTime = args["expireTime"] as? Int {
           subscrData.expireTime = NSNumber(value:expireTime) }
        
        if let mimeSubType = args["mimeSubType"] as? String {
           subscrData.mimeSubtype = mimeSubType }

        if let eventType = args["eventType"] as? String {
           subscrData.eventType = eventType }

        if let body = args["body"] as? String {
           subscrData.body = body }

        let err = _siprixModule.subscrCreate(subscrData)
        if(err == kErrorCodeEOK){
            result(subscrData.mySubscrId)
        }else{
            result(FlutterError(code: String(err), message: _siprixModule.getErrorText(err), details: subscrData.mySubscrId))
        }
    }

    func handleSubscriptionDelete(_ args : ArgsMap, result: @escaping FlutterResult) {
        let subscrId = args[kArgSubscrId] as? Int

        if(subscrId != nil) {
            let err = _siprixModule.subscrDestroy(Int32(subscrId!))
            sendResult(err, result:result)
        }else{
            sendBadArguments(result:result)
        }
    }

    ////////////////////////////////////////////////////////////////////////////////////////
    //Siprix PushKit implementation
    
    func handleDvcGetPushkitToken(_ args : ArgsMap, result: @escaping FlutterResult) {
        result(_pushKitProvider?.getToken())
    }
    
    func handleDvcUpdCallKitDetails(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callKit_callUUID = args[kArgCallKitUuid] as? String
        let localizedName = args[kArgPushName] as? String
        let genericHandle = args[kArgPushHandle] as? String
        let withVideo = args[kArgWithVideo] as? Bool
        let callId   = args[kArgCallId] as? Int
        
        //Check argument
        let uuid = (callKit_callUUID != nil) ? UUID(uuidString: callKit_callUUID!) : nil
        if(uuid==nil) {
            sendBadArguments(result:result)
        }
        else {
            //Call exist update details
            _callKitProvider?.sipAppUpdateCallDetails(uuid!, callId:callId,
                            localizedName:localizedName, genericHandle:genericHandle, withVideo:withVideo)
        }
        sendResult(kErrorCodeEOK, result:result)
    }

    func handleDvcGetCallKitUUID(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId   = args[kArgCallId] as? Int

        if(callId != nil) {
            result(_callKitProvider?.getCallKitUUID(callId!))
        } else {
            sendBadArguments(result:result)
        }
    }

    func handleDvcEndCallKitCall(_ args : ArgsMap, result: @escaping FlutterResult) {
        let uuidStr = args[kArgCallKitUuid] as? String
        let reason  = args["reason"] as? Int
        let callUuid = (uuidStr != nil) ? UUID(uuidString: uuidStr!) : nil

        if((callUuid != nil)&&(reason != nil)) {
            let err = (_callKitProvider != nil) ? _callKitProvider!.cxActionEndCall(callUuid!, reason:reason!) : kErrorCodeEOK
            sendResult(err, result:result)
        } else {
            sendBadArguments(result:result)
        }
    }


    ////////////////////////////////////////////////////////////////////////////////////////
    //Siprix Devices methods implementation
    
    func handleDvcGetPlayoutNumber(_ args : ArgsMap, result: @escaping FlutterResult) {
        //let data = SiprixDevicesNumbData()
        //_siprixModule.dvcGetPlayoutDevices(data)
        result(_devicesList.getCount())//result(data.number)
    }

    func handleDvcGetRecordNumber(_ args : ArgsMap, result: @escaping FlutterResult) {
        //let data = SiprixDevicesNumbData()
        //_siprixModule.dvcGetRecordingDevices(data)
        result(0)//result(data.number)
    }

    func handleDvcGetVideoNumber(_ args : ArgsMap, result: @escaping FlutterResult) {
        //let data = SiprixDevicesNumbData()
        //_siprixModule.dvcGetVideoDevices(data)
        result(0)//result(data.number)
    }

    func handleDvcGetPlayout(_ args : ArgsMap, result: @escaping FlutterResult) {
        //doGetDevice(DvcType.Playout, args:args, result:result)
        
        let dvcIndex = args[kArgDvcIndex] as? Int
        if(dvcIndex == nil) {
            sendBadArguments(result:result)
            return
        }
        
        var argsMap = [String:Any]()
        let guid = _devicesList.getDeviceGuid(dvcIndex!)
        argsMap[kArgDvcIsSel] = _devicesList.isSelected(guid)
        argsMap[kArgDvcName] = _devicesList.getName(guid)
        argsMap[kArgDvcGuid] = guid.rawValue
        result(argsMap);
    }

    func handleDvcGetRecording(_ args : ArgsMap, result: @escaping FlutterResult) {
        //doGetDevice(DvcType.Recording, args:args, result:result)
    }

    func handleDvcGetVideo(_ args : ArgsMap, result: @escaping FlutterResult) {
        //doGetDevice(DvcType.Video, args:args, result:result)
    }

    func handleDvcGetSelPlayout(_ args : ArgsMap, result: @escaping FlutterResult) {
        result(FlutterError(code: "-", message: "Not supported", details: nil))
    }

    func handleDvcGetSelRecording(_ args : ArgsMap, result: @escaping FlutterResult) {
        result(FlutterError(code: "-", message: "Not supported", details: nil))
    }

    func handleDvcGetSelRingtone(_ args : ArgsMap, result: @escaping FlutterResult) {
        result(FlutterError(code: "-", message: "Not supported", details: nil))
    }

    func handleDvcSetRingtone(_ args : ArgsMap, result: @escaping FlutterResult) {
        result(FlutterError(code: "-", message: "Not supported", details: nil))
    }

    func handleDvcSetPlayout(_ args : ArgsMap, result: @escaping FlutterResult) {
        //doGetDevice(.Playout, args:args, result:result)
        
        let dvcIndex = args[kArgDvcIndex] as? Int
        if(dvcIndex == nil) {
            sendBadArguments(result:result)
            return
        }
        
        let ret : Bool = _devicesList.toggleRoute(dvcIndex!, _siprixModule:_siprixModule);
        //switch(dvcIndex) {
        //    case AudioDevices.kOutSpeaker:     ret = _siprixModule.overrideAudioOutput(toSpeaker: true)
        //    case AudioDevices.kOutEarPiece:    ret = _siprixModule.overrideAudioOutput(toSpeaker: false)
        //    case AudioDevices.kRouteBluetooth: ret = _siprixModule.routeAudioToBluetooth()
        //    case AudioDevices.kRouteBuildIn:   ret = _siprixModule.routeAudioToBuiltIn()
        //    default:                           ret = false;
        //}

        if (ret) { result("Success") }
        else     { result(FlutterError(code: "-", message: "Can't overrideAudioOutput/set route", details: nil)) }
    }

    func handleDvcSetRecording(_ args : ArgsMap, result: @escaping FlutterResult) {
        //doGetDevice(.Recording, args:args, result:result)
    }

    func handleDvcSetVideo(_ args : ArgsMap, result: @escaping FlutterResult) {
        let err = _siprixModule.switchCamera();
        sendResult(err, result:result);
    }

    func handleDvcSwitchCamera(_ args : ArgsMap, result: @escaping FlutterResult) {
        let err = _siprixModule.switchCamera();
        sendResult(err, result:result);
    }

    func handleDvcSetVideoParams(_ args : ArgsMap, result: @escaping FlutterResult) {
        let vdoData = SiprixVideoData()
        
        if let noCameraImgPath = args["noCameraImgPath"] as? String {
           vdoData.noCameraImgPath = noCameraImgPath }
        
        if let framerateFps = args["framerateFps"] as? Int {
           vdoData.framerateFps = NSNumber(value: framerateFps) }
        
        if let bitrateKbps = args["bitrateKbps"] as? Int {
           vdoData.bitrateKbps = NSNumber(value: bitrateKbps) }
        
        if let height = args["height"] as? Int {
           vdoData.height = NSNumber(value: height) }
        
        if let width = args["width"] as? Int {
           vdoData.width = NSNumber(value: width) }
        
        let err = _siprixModule.dvcSetVideoParams(vdoData)
        sendResult(err, result:result)
    }
    
    ////////////////////////////////////////////////////////////////////////////////////////
    //Video methods
    
    func handleVideoRendererCreate(_ args : ArgsMap, result: @escaping FlutterResult) {
        let renderer = FlutterVideoRenderer(textureRegistry:_textureRegistry)
        let textureId = renderer.registerTextureAndCreateChannel(binMessenger:_binMessenger)
        _renderers[textureId] = renderer
        result(textureId)
    }
    
    func handleVideoRendererSetSrc(_ args : ArgsMap, result: @escaping FlutterResult) {
        let callId   = args[kArgCallId] as? Int
        let textureId = args[kArgVideoTextureId] as? Int64

        if((callId == nil)||(textureId == nil)) {
            sendBadArguments(result:result)
            return
        }
        
        let renderer = _renderers[textureId!]
        if(renderer == nil) {
            result(FlutterError(code: "-", message: "Renderer for specified texture doesn't exist", details: nil))
            return
        }
        
        //Unsubscribe from previous call
        if(renderer!.srcCallId != FlutterVideoRenderer.kInvalidCallCallId) {
            _siprixModule.callSetVideoRenderer(renderer!.srcCallId, renderer: nil)
        }
        
        //Set new call
        renderer!.srcCallId = Int32(callId!)
        let err = _siprixModule.callSetVideoRenderer(renderer!.srcCallId, renderer: renderer)
        sendResult(err, result:result)
    }
    
    func handleVideoRendererDispose(_ args : ArgsMap, result: @escaping FlutterResult) {
        let textureId = args[kArgVideoTextureId] as? Int64
        if(textureId == nil) {
            sendBadArguments(result:result)
            return
        }
        
        let renderer = _renderers[textureId!]
        if(renderer != nil) {
            _siprixModule.callSetVideoRenderer(renderer!.srcCallId, renderer: nil)
            _renderers.removeValue(forKey: textureId!)
        }
    }
    
    ////////////////////////////////////////////////////////////////////////////////////////
    //Helpers methods
    
    func sendResult(_ err : Int32, result: @escaping FlutterResult) {
        if (err == kErrorCodeEOK) {
            result("Success")
        } else {
            result(FlutterError(code: String(err), message: _siprixModule.getErrorText(err), details: nil))
        }
    }
    
    func sendBadArguments(result: @escaping FlutterResult){
        result(FlutterError(code: "-", message: kBadArgumentsError, details: nil))
    }
    
    func setRingtonePath(_ err : Int32, assetPath: String?) {
        if (err != kErrorCodeEOK) || (assetPath == nil) || (_callKitProvider != nil) {
            return;
        }

        let exists = (FileManager.default.fileExists(atPath:assetPath!))
        if(exists) {
            _siprixModule.writeLog("Ringtone path: '\(assetPath!)' - exists")
            _eventHandler.setRingTonePath(assetPath!)
            return;
        }

        let index = assetPath!.lastIndex(of: "/")
        if(index != nil) {
            let updatedPath = _siprixModule.homeFolder() + assetPath!.suffix(from: index!).dropFirst()
            _siprixModule.writeLog("Ringtone path updated: '\(updatedPath)'")
            _eventHandler.setRingTonePath(updatedPath)
        }
    }
    
}//SiprixVoipSdkPlugin


///////////////////////////////////////////////////////////////////////////////////////////////////
///SiprixPushRegistry

class SiprixPushRegistry : NSObject, PKPushRegistryDelegate {
    static let shared = SiprixPushRegistry()
    private var _callKitProvider : SiprixCxProvider?
    private var _registry: PKPushRegistry?
    private var _token: String?

    private override init() {
        super.init()
    }

    public func setCallKitProvider(_ callKitProvider : SiprixCxProvider?) {
        _callKitProvider = callKitProvider
        if(callKitProvider == nil) {
            _registry?.desiredPushTypes = nil
            _registry?.delegate = nil
            _registry = nil
        }else{
            let newreg = PKPushRegistry(queue: .main)
            newreg.delegate = self
            newreg.desiredPushTypes = [.voIP]
            _registry = newreg
        }
    }

    public func getToken() -> String? {
        if(_token == nil) {
            let data = _registry?.pushToken(for: .voIP)
            _token = (data != nil) ? format(data!) : nil
        }
        return _token
    }
    
    func format(_ token: Data) -> String? {
        return token.map { String(format: "%02x", $0) }.joined()
    }
    
    public func pushRegistry(_ registry: PKPushRegistry, didUpdate pushCredentials: PKPushCredentials, for type: PKPushType) {
        if(type == .voIP) {
            _token = format(pushCredentials.token)
        }
    }

    public func pushRegistry(_ registry: PKPushRegistry, didInvalidatePushTokenFor type: PKPushType) {
        if(type == .voIP) {
            _token = nil
        }
    }

    public func pushRegistry(_ registry: PKPushRegistry, didReceiveIncomingPushWith payload:
                                PKPushPayload, for type: PKPushType, completion: @escaping () -> Void) {
        if(type == .voIP) {
            _callKitProvider?.didReceiveIncomingPush(payload.dictionaryPayload)
        }
        completion()
    }

}//SiprixPushRegistry

///////////////////////////////////////////////////////////////////////////////////////////////////
///SiprixCxProvider

class SiprixCxProvider : NSObject, CXProviderDelegate {
    private let _siprixModule : SiprixModule
    private let _eventHandler : SiprixEventHandler
    private let _cxProvider: CXProvider!
    private let _cxCallCtrl: CXCallController
    private let _allowMuteByCallKit: Bool
    private let _reportCallAsVideo: Bool
    private var _callsList: [CallModel] = []
    private var _isAudioSessionActivated = false
    private var _isEnabledPushKit = false

    static let kECallNotFound: Int32       = -1040
    static let kEConfRequires2Calls: Int32 = -1055
    
    init(_ module:SiprixModule, eventHandler:SiprixEventHandler, 
         singleCallMode:Bool, includeInRecents:Bool, 
         allowMuteByCallKit:Bool, isEnabledPushKit:Bool, reportCallAsVideo:Bool) {
        _siprixModule = module
        _eventHandler = eventHandler
        _allowMuteByCallKit = allowMuteByCallKit
        _reportCallAsVideo = reportCallAsVideo
        _isEnabledPushKit = isEnabledPushKit
        
        _cxCallCtrl = CXCallController()
        _cxProvider = CXProvider(configuration: Self.makeConfig(singleCallMode, includeInRecents:includeInRecents))
        
        super.init()
        _cxProvider.setDelegate(self, queue: DispatchQueue.main)
    
        _siprixModule.writeLog("CxProvider: created")
    }

    func endAllCalls() {
        _callsList.forEach { call in
            call.cxEndAction?.fulfill()
            call.cxEndAction = nil
            _cxProvider.reportCall(with:call.uuid, endedAt: nil, reason: .remoteEnded)
        }
        _callsList.removeAll()
        _cxProvider.invalidate()
    }

    //--------------------------------------------------------
    //Event handlers
    
    func containsCall(_ callId: Int) -> Bool {
        return _callsList.contains(where: {$0.id == callId})
    }

    func contains2Calls() ->Bool {
        return (_callsList.count > 1)
    }

    func onSipProceeding(_ callId: Int) {
        let call = _callsList.first(where: {$0.id == callId})
        if(call != nil) {
            _cxProvider.reportOutgoingCall(with:call!.uuid, startedConnectingAt: nil) //now
        }
    }
    
    func onSipTerminated(_ callId: Int) {
        //DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(250)) { [weak self] in
        //    self?.manualDeactivateAudioSession()
        //}

        guard let callIdx = _callsList.firstIndex(where: {$0.id == callId}) else {
            _siprixModule.writeLog("CxProvider: onSipTerminated call not found callId:\(callId)")
            return
        }

        let call = self._callsList[callIdx]
            
        call.cxEndAction?.fulfill()
        call.cxEndAction = nil

        if(!call.endedByLocalSide) {
            var reason : CXCallEndedReason = .failed
            if(call.connectedSuccessfully || call.isIncoming) {  reason = .remoteEnded } else
            if(!call.isIncoming) { reason = .unanswered }
            
            self._cxProvider.reportCall(with:call.uuid, endedAt: nil, reason: reason)
        }
        //Remove call item from collection
        _callsList.remove(at:callIdx)
        _siprixModule.writeLog("CxProvider: onSipTerminated remove callId:\(call.id) <=> \(call.uuid)")
    }
    
    func onSipConnected(_ callId: Int, withVideo:Bool) {
        //Find call
        guard let call = self._callsList.first(where: {$0.id == callId}) else {
            _siprixModule.writeLog("CxProvider: onSipConnected not found callId:\(callId)")
            return
        }

        //Activate audio (case when enabled PushKit+CallKit, push notif not received or didActivate hasn't triggered)
        manualActivateAudioSessionAsync()

        //Set 'connected' time of the outgoing call
        call.connectedSuccessfully = true
        if(!call.isIncoming) {
            _cxProvider.reportOutgoingCall(with:call.uuid, connectedAt: nil)
        }

        //Update 'withVideo' flag
        //if(call.withVideo != withVideo) {
            call.withVideo = withVideo

            let update = CXCallUpdate()
            update.hasVideo = withVideo
            update.supportsHolding = true
            update.supportsDTMF = true
            update.supportsGrouping = true
            update.supportsUngrouping = true
            _cxProvider.reportCall(with: call.uuid, updated: update)
            _siprixModule.writeLog("CxProvider: onSipConnected callId:\(callId)")
        //}
    }

    func manualActivateAudioSessionAsync() {
        DispatchQueue.main.asyncAfter(deadline: .now() + .milliseconds(550)) { [weak self] in
            self?.manualActivateAudioSession()
        }
    }

    func manualActivateAudioSession() {
        //Case when enabled PushKit+CallKit, but push notif hasn't received or didActivate hasn't triggered
        if(!_isAudioSessionActivated && _isEnabledPushKit && !_callsList.isEmpty) {
            _siprixModule.writeLog("CxProvider: manually activate audio session")
            _siprixModule.activate(AVAudioSession.sharedInstance())
            _isAudioSessionActivated = true
        }
    }

    func manualDeactivateAudioSession() {
        if(_isAudioSessionActivated && _isEnabledPushKit && _callsList.isEmpty) {
            _siprixModule.writeLog("CxProvider: manually deactivate audio session")
            _siprixModule.deactivate(AVAudioSession.sharedInstance())
            _isAudioSessionActivated = false
        }
    }

    func onSipIncoming(_ callId:Int, withVideo:Bool, hdrFrom:String, hdrTo:String) {
        let call = CallModel(callId:callId, withVideo:withVideo, from:hdrFrom)
        _callsList.append(call)

        reportNewIncomingCall(call)
        _siprixModule.writeLog("CxProvider: onSipIncoming - added new call with uuid:\(call.uuid)")
    }

    public func onPushIncoming(from:String) -> String {
        let call = CallModel(callId:kInvalidId, withVideo:_reportCallAsVideo, from:from)
        _callsList.append(call)
        
        reportNewIncomingCall(call)
        
        _siprixModule.writeLog("CxProvider: onPushIncoming - added new call with uuid:\(call.uuid)")
        return call.uuid.uuidString
    }

    func getCallerName(_ dictionaryPayload: [AnyHashable: Any]) -> String {
        let kPushDictKey = "callerName"
        let kInfoPlistKey = "DefCallerName"
        let kDefName = "SiprixPushKit"
        if let aps = dictionaryPayload["aps"] as? [String: Any],
           let name = aps[kPushDictKey] as? String {
             return name
        }
        else if let name = Bundle.main.object(forInfoDictionaryKey: kInfoPlistKey) as? String {
             return name
        }
        else {
            return kDefName
        }
    }

    public func didReceiveIncomingPush(_ dictionaryPayload : [AnyHashable : Any]) {
        //Add and report incoming call
        let callKit_callUUID = onPushIncoming(from:getCallerName(dictionaryPayload))

        //Log details and refresh registration
        _siprixModule.writeLog("CxProvider: didReceiveIncomingPushWith: \(dictionaryPayload)")
        _siprixModule.handleIncomingPush()

       //Notify app
        _eventHandler.didReceiveIncomingPush(dictionaryPayload, callKit_callUUID:callKit_callUUID)
    }

    func reportNewIncomingCall(_ call : CallModel) {
        let update = CXCallUpdate()
        update.remoteHandle = CXHandle(type: .generic, value: call.fromTo)
        update.hasVideo = call.withVideo || _reportCallAsVideo
        update.supportsUngrouping = true
        update.supportsGrouping = true
        update.supportsHolding = true
        update.supportsDTMF = true
        
        _cxProvider.reportNewIncomingCall(with: call.uuid, update: update,
                                 completion: { error in self.printResult("CXCallUpdate", err:error)
        })
    }

    func proceedCxAnswerAction(_ call: CallModel) {
        call.answeredByCallKit = false
        let err = _siprixModule.callAccept(Int32(call.id), withVideo:call.withVideo)
        if (err == kErrorCodeEOK) { call.cxAnswerAction?.fulfill() }
        else                      { call.cxAnswerAction?.fail()    }
        _siprixModule.writeLog("CxProvider: proceedCxAnswerAction err:\(err) sipCallId:\(call.id) uuid:\(call.uuid))")
    }

    func proceedCxEndAction(_ call: CallModel) {
        var err = kErrorCodeEOK
        if(call.isIncoming && !call.connectedSuccessfully) {
            err = _siprixModule.callReject(Int32(call.id), statusCode:486)
        } else {
            call.endedByLocalSide = true
            err = _siprixModule.callBye(Int32(call.id))
        }

        if (err != kErrorCodeEOK) {
            call.cxEndAction?.fail()
        }
        _siprixModule.writeLog("CxProvider: proceedCxEndAction err:\(err) sipCallId:\(call.id) uuid:\(call.uuid))")
    }

    public func getCallKitUUID(_ callId:Int) -> String? {
        let call = _callsList.first(where: {$0.id == callId})
        return call?.uuid.uuidString;
    }

    public func sipAppUpdateCallDetails(_ callKit_callUUID:UUID, callId:Int?,
                                       localizedName:String?, genericHandle:String?, withVideo:Bool?) {
        guard let call = self.getCallByUUID(callKit_callUUID) else {
            self._siprixModule.writeLog("CxProvider: sipAppUpdateCallDetails uuid:\(callKit_callUUID) call not found")
            if(callId != nil) {//Reject SIP call as CallKit part not found
              _siprixModule.callReject(Int32(callId!), statusCode:486)
            }
            return
        }

        if(callId != nil) {
            //INVITE received - match SIP callId and UUID
            self._siprixModule.writeLog("CxProvider: sipAppUpdateCallDetails uuid:\(callKit_callUUID) set sipCallId:\(callId!)")
            call.setSipCallId(callId: callId!, withVideo: withVideo)

            if(call.answeredByCallKit) {
                self.proceedCxAnswerAction(call)
            }
        }

        if((genericHandle != nil)||(localizedName != nil)||(withVideo != nil)) {
            self._siprixModule.writeLog("CxProvider: sipAppUpdateCallDetails uuid:\(callKit_callUUID) genericHandle:\(String(describing: genericHandle)) localizedName:\(String(describing: localizedName)) withVideo:\(String(describing: withVideo))")
            
            let update = CXCallUpdate()
            if(genericHandle != nil) { update.remoteHandle = CXHandle(type: .generic, value: genericHandle!) }
            if(localizedName != nil) { update.localizedCallerName = localizedName! }
            if(withVideo != nil)     { update.hasVideo = withVideo! }

            update.supportsUngrouping = true
            update.supportsGrouping = true
            update.supportsHolding = true
            update.supportsDTMF = true
            
            self._cxProvider.reportCall(with: call.uuid, updated: update)
        }
    }

    public func onSipRedirected(origCallId: Int, relatedCallId: Int, referTo: String) {
        let origCall = _callsList.first(where: {$0.id == origCallId})//Find 'origCallId'
        if(origCall != nil) {
            //Clone 'origCall' and add to collection of calls as related one
            _callsList.append(CallModel(callId:relatedCallId, withVideo:origCall!.withVideo, from:origCall!.fromTo))
        }
    }
    
    //--------------------------------------------------------
    //Actions

    private static func makeConfig(_ singleCallMode : Bool, includeInRecents : Bool) ->CXProviderConfiguration {
        let providerConfiguration : CXProviderConfiguration
        if #available(iOS 14.0, *) {
            providerConfiguration = CXProviderConfiguration()
        } else {
            providerConfiguration = CXProviderConfiguration(localizedName: "AppName")
        }
        
        providerConfiguration.supportsVideo = true
        providerConfiguration.includesCallsInRecents = includeInRecents
        providerConfiguration.maximumCallGroups = singleCallMode ? 1 : 5
        providerConfiguration.maximumCallsPerCallGroup = singleCallMode ? 1 : 5
        providerConfiguration.supportedHandleTypes = [.phoneNumber, .generic]
        
        if let iconMaskImage = UIImage(named: "CallKitIcon") {
            providerConfiguration.iconTemplateImageData = iconMaskImage.pngData()
        }
        return providerConfiguration
    }

    func cxActionNewOutgoingCall(_ destData : SiprixDestData) {
        //Hold existing calls
        let transaction = CXTransaction()
        _callsList.forEach { call in
            if(!call.isHeld) {
                transaction.addAction(CXSetHeldCallAction(call: call.uuid, onHold: true))
            }
        }

        //Add new call
        let call = CallModel(destData)
        _callsList.append(call)

        let handle = CXHandle(type: .generic, value: destData.toExt)
        let startAction = CXStartCallAction(call: call.uuid, handle: handle)
        startAction.isVideo = call.withVideo
        transaction.addAction(startAction)

        _cxCallCtrl.request(transaction) { error in self.printResult("CXStart", err:error) }
    }

    func cxActionPlayDtmf(_ callId:Int, digits: String) -> Int32 {
        let call = _callsList.first(where: {$0.id == callId})
        if(call != nil) {
            let action = CXPlayDTMFCallAction(call: call!.uuid, digits: digits, type: .singleTone)
            let transaction = CXTransaction(action: action)
        
            _cxCallCtrl.request(transaction) { error in self.printResult("CXPlayDTMF", err:error) }
            return kErrorCodeEOK;
        }
        return SiprixCxProvider.kECallNotFound
    }

    func cxActionSetHeld(_ callId:Int) -> Int32 {
        let call = _callsList.first(where: {$0.id == callId})
        if(call != nil) {
            let action = CXSetHeldCallAction(call: call!.uuid, onHold: !call!.isHeld)
            let transaction = CXTransaction(action: action)
        
            _cxCallCtrl.request(transaction) { error in self.printResult("CXSetHeld", err:error) }
            return kErrorCodeEOK;
        }
        return SiprixCxProvider.kECallNotFound
    }

    func cxActionSetMuted(_ callId:Int, muted: Bool) -> Int32 {
        _siprixModule.writeLog("CxProvider: action CXSetMuted callId:\(callId) muted:\(muted)")
        
        let call = _callsList.first(where: {$0.id == callId})
        if(call != nil) {
            call!.micMuted = muted
            let action = CXSetMutedCallAction(call: call!.uuid, muted: muted)
            let transaction = CXTransaction(action: action)
        
            _cxCallCtrl.request(transaction) { error in self.printResult("CXSetMuted", err:error) }
            return kErrorCodeEOK;
        }
        return SiprixCxProvider.kECallNotFound
    }
    
    public func cxActionEndCall(_ callId:Int) -> Int32 {
        guard let call = _callsList.first(where: {$0.id == callId}) else {
          return SiprixCxProvider.kECallNotFound
        }

        doEndCall(call.uuid)
        return kErrorCodeEOK;
    }

    public func cxActionEndCall(_ callKit_callUUID:UUID, reason: Int) -> Int32 {
        guard let callIdx = _callsList.firstIndex(where: {$0.uuid == callKit_callUUID}) else {
           return SiprixCxProvider.kECallNotFound
        }

        let call = self._callsList[callIdx]
        if((call.id == kInvalidId) && (reason >= 1 && reason <= 5)) {
            _siprixModule.writeLog("cxActionEndCall uuid:\(callKit_callUUID) reason:\(reason) SIP hasn't received yet")
            _cxProvider.reportCall(with:call.uuid, endedAt: nil, reason: CXCallEndedReason(rawValue: reason)!)
            _callsList.remove(at:callIdx)
        }else{
            doEndCall(call.uuid)
        }
        return kErrorCodeEOK
    }

    func doEndCall(_ callUUID:UUID) {
        _siprixModule.writeLog("CxProvider: endCall uuid:\(callUUID)")

        let action = CXEndCallAction(call: callUUID)
        let transaction = CXTransaction(action: action)
        _cxCallCtrl.request(transaction) { error in self.printResult("CXEndCall", err:error) }
    } 

    func cxActionSwitchToCall(_ callId:Int) -> Int32 {
        let callToSwitch = _callsList.first(where: {$0.id == callId})
        if(callToSwitch != nil) {
            //Unhold callToSwitch, hold the rest
            let transaction = CXTransaction()
            _callsList.forEach { call in
                let newHoldState = callToSwitch!.uuid != call.uuid
                if(newHoldState != call.isHeld) {
                    transaction.addAction(CXSetHeldCallAction(call: call.uuid, onHold: newHoldState))
                }
            }
            _cxCallCtrl.request(transaction) { error in self.printResult("CXSwitchToCallAction", err:error) }
            return kErrorCodeEOK
        }
        return SiprixCxProvider.kECallNotFound
    }

    func cxActionGroupCall() -> Int32 {
        let callsWithSipId = _callsList.filter{ $0.id != 0}
        if(callsWithSipId.count >= 2) {
            let groupAction = CXSetGroupCallAction(call: callsWithSipId[0].uuid, callUUIDToGroupWith: callsWithSipId[1].uuid)
            let transaction = CXTransaction()
            transaction.addAction(groupAction)
            
            _callsList.forEach { call in
                if(call.isHeld) {
                    transaction.addAction(CXSetHeldCallAction(call: call.uuid, onHold: false))
                }
            }
        
            _cxCallCtrl.request(transaction) { error in self.printResult("CXSetGroupCallAction", err:error) }
            return kErrorCodeEOK;
        }
        return SiprixCxProvider.kEConfRequires2Calls
    }

    func cxActionAnswer(_ callId:Int, withVideo:Bool) -> Int32 {
        guard let call = _callsList.first(where: {$0.id == callId}) else {
            return SiprixCxProvider.kECallNotFound
        }

        call.withVideo = withVideo
        let action = CXAnswerCallAction(call: call.uuid)
        let transaction = CXTransaction(action: action)

        _cxCallCtrl.request(transaction) { error in self.printResult("CXAnswer", err:error) }
        return kErrorCodeEOK;
    }
    
    func printResult(_ name: String, err: Error?) {
        let strErr = (err != nil) ? ("<\(name)> \(err!)") : ("<\(name)> requested successfully")
        _siprixModule.writeLog("CxProvider: completion: \(strErr)")
    }

    ///------------------------------------------------------------------------------
    ///CXProviderDelegate
    ///
    func providerDidReset(_ provider: CXProvider) {
        _siprixModule.writeLog("CxProvider: providerDidReset")
    }
    
    func provider(_: CXProvider, perform action: CXStartCallAction) {
        let call = getCallByUUID(action.callUUID)
        if(call != nil) {
            action.fulfill()
            _siprixModule.writeLog("CxProvider: CXStartCall success uuid:\(action.callUUID)")
        } else {
            action.fail()
            _siprixModule.writeLog("CxProvider: CXStartCall not found uuid:\(action.callUUID)")
        }
    }
    
    func provider(_: CXProvider, perform action: CXEndCallAction) {
        guard let callIdx = _callsList.firstIndex(where: {$0.uuid == action.callUUID}) else {
            _siprixModule.writeLog("CxProvider: CXEndCall uuid:\(action.callUUID) not found")
            action.fail()
            return
        }

        let call = self._callsList[callIdx]
        if(call.id == kInvalidId) {
            _siprixModule.writeLog("CxProvider: CXEndCall uuid:\(action.callUUID) SIP hasn't received yet")
            _callsList.remove(at:callIdx)
            action.fulfill()
        }else{
            _siprixModule.writeLog("CxProvider: CXEndCall uuid:\(action.callUUID) callId:\(call.id)")
            call.cxEndAction = action
            proceedCxEndAction(call)
        }
    }

    func provider(_: CXProvider, perform action: CXAnswerCallAction) {
        guard let call = getCallByUUID(action.callUUID) else {
            _siprixModule.writeLog("CxProvider: CXAnswer uuid:\(action.callUUID) not found")
            action.fail()
            return
        }

        call.cxAnswerAction = action
        call.answeredByCallKit = true
        
        if (call.id == kInvalidId) {
            _siprixModule.writeLog("CxProvider: CXAnswer uuid:\(action.callUUID) SIP hasn't received yet")
            _eventHandler.onCallKitAnswered(action.callUUID)
        }else{
            _siprixModule.writeLog("CxProvider: CXAnswer uuid:\(action.callUUID) callId:\(call.id)")
            proceedCxAnswerAction(call)
        }
    }

    func provider(_: CXProvider, perform action: CXPlayDTMFCallAction) {
        _siprixModule.writeLog("CxProvider: CXPlayDTMF uuid:\(action.callUUID) dtmf:\(action.digits)")
       
        let call = getCallByUUID(action.callUUID)
        if((call != nil) && (_siprixModule.callSendDtmf(Int32(call!.id), dtmfs:action.digits) == kErrorCodeEOK)) {
            action.fulfill()
        }else{
            action.fail()
        }
    }

    func provider(_: CXProvider, perform action: CXSetHeldCallAction) {
        var res:Int32 = -1
        let call = getCallByUUID(action.callUUID)
        if((call != nil)&&(call!.isHeld != action.isOnHold)) {
            call!.isHeld = action.isOnHold//TODO check, may be fullfil only when event received
            res = _siprixModule.callHold(Int32(call!.id))
            action.fulfill()
        }else{
            action.fail()
        }
        _siprixModule.writeLog("CxProvider: CXSetHeld uuid:\(action.callUUID) isOnHold:\(action.isOnHold) res:\(res)")

        //Activate audio (case when SIP call interrupted by GSM, GSM ended by remote side, call unhold, but didActivate hasn't triggered)
        if(!action.isOnHold) {
            manualActivateAudioSessionAsync()
        }
    }

    func provider(_: CXProvider, perform action: CXSetMutedCallAction) {
        var res:Int32 = -1
        let call = getCallByUUID(action.callUUID)
        if(call != nil)&&(_allowMuteByCallKit || (call!.micMuted == action.isMuted)) {
            res = _siprixModule.callMuteMic(Int32(call!.id), mute:action.isMuted)
            _eventHandler.onCallKitMuted(call!.id, mute:action.isMuted)
            action.fulfill()
        }
        else {
            action.fail()
        }
        _siprixModule.writeLog("CxProvider: perform CXSetMuted uuid:\(action.callUUID) muted:\(action.isMuted) res:\(res)")
    }
        
    func provider(_: CXProvider, timedOutPerforming action: CXAction) {
        _siprixModule.writeLog("CxProvider: CXAction timedOutPerforming uuid:\(action.uuid)")
    }
    
    func provider(_: CXProvider, perform action: CXSetGroupCallAction) {
        let call = getCallByUUID(action.callUUID)
        if(call == nil) {
            _siprixModule.writeLog("CxProvider: CXSetGroup not found uuid:\(action.callUUID)")
            action.fail()
            return
        }
        
        if (action.callUUIDToGroupWith != nil) {
            let err = _siprixModule.mixerMakeConference()//TODO fix case when callKit started conf, but flutter can't see that
            _siprixModule.writeLog("CxProvider: CXSetGroup group uuid:\(action.callUUID) with:\(action.callUUIDToGroupWith!) err:\(err)")
            //_siprixModule._eventHandler.onCallConfStarted()
        } else {
            _siprixModule.writeLog("CxProvider: CXSetGroup ungroup uuid:\(action.callUUID)")
            _siprixModule.mixerSwitchCall(Int32(call!.id))
        }
        action.fulfill()
    }
   
    func provider(_ provider: CXProvider, didActivate audioSession: AVAudioSession) {
        _siprixModule.writeLog("CxProvider: didActivate")
        _siprixModule.activate(audioSession)
        _isAudioSessionActivated = true
    }

    func provider(_: CXProvider, didDeactivate audioSession: AVAudioSession) {
        _siprixModule.writeLog("CxProvider: didDeactivate")
        _siprixModule.deactivate(audioSession)
        _isAudioSessionActivated = false
    }

    public func  getCallByUUID(_ uuid: UUID) -> CallModel? {
        return _callsList.first(where: {$0.uuid == uuid})
    }

    class CallModel : Identifiable, Equatable {
        private(set) var uuid = UUID()
        private(set) var mySipCallId : Int  //Assigned by Siprix module.
        //When this instance created by push - 'myCallId' will set to 'kInvalidId
        //  and proper value assigned only when received SIP INVITE
        //App has to match call by comparing data from push and SIP.
        
        public var withVideo = false
        public let isIncoming : Bool
        public var isHeld : Bool = false
        public var connectedSuccessfully = false
        public var answeredByCallKit = false
        public var endedByLocalSide = false
        public var micMuted = false
        public var fromTo : String

        public var cxAnswerAction : CXAnswerCallAction?
        public var cxEndAction : CXEndCallAction?

        init(_ destData:SiprixDestData) {
            self.mySipCallId = Int(destData.myCallId)
            self.isIncoming = false

            self.withVideo = destData.withVideo?.boolValue ?? false
            self.fromTo = destData.toExt
        }

        init(callId:Int, withVideo:Bool, from:String) {
            self.mySipCallId = callId
            self.isIncoming = true
            self.withVideo = withVideo
            self.fromTo = from
        }

        public func setSipCallId(callId:Int, withVideo:Bool?) {
            self.mySipCallId = callId
            if(withVideo != nil) { self.withVideo = withVideo! }
        }
    
        var id : Int { get { return mySipCallId } }
        
        static func ==(lhs: CallModel, rhs: CallModel) -> Bool {
            return lhs.uuid == rhs.uuid
        }
    }
    
}//SiprixCxProvider

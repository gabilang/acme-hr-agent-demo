import ballerinax/ai.wso2.integration;

listener integration:CloudVoiceListener voiceListener = new (9090);

isolated service integration:VoiceService on voiceListener {
    isolated remote function onChatMessage(integration:ChatMessage message) returns string|error {
        string response = check hrAgent.run(message.message, sessionId = message.sessionId);
        return response;
    }
}

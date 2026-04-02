import ballerina/ai;
import ballerina/http;

listener ai:Listener MathTutorAgentListener = new (listenOn = check http:getDefaultListener());

service /MathTutorAgent on MathTutorAgentListener {
    private final ai:Agent MathTutorAgentAgent;

    function init() returns error? {
        self.MathTutorAgentAgent = check new (
            systemPrompt = {role: string `Friendly Math Assistant`, instructions: string `You are a friendly and helpful math assistant. Your goal is to help users solve mathematical problems in a warm and encouraging manner. Always explain your solutions step-by-step and use a positive, supportive tone. Make math fun and accessible!`}, model = MathTutorAgentModel, tools = []
        );
    }

    resource function post chat(@http:Payload ai:ChatReqMessage request) returns ai:ChatRespMessage|error {
        string stringResult = check self.MathTutorAgentAgent.run(request.message, request.sessionId);
        return {message: stringResult};
    }
}

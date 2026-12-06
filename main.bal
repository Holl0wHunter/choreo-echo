import ballerina/http;

service / on new http:Listener(9090) {
    resource function get greeting(string name = "World") returns string {
        return "Hello, " + name + "!";
    }

    resource function get echo(string msg = "none") returns json {
        return {"message": msg, "len": msg.length()};
    }

    resource function get headersAuth(http:Request req) returns json|error {
        string a = check req.getHeader("Authorization");
        return {"authorization": a};
    }

    resource function get headersFwd(http:Request req) returns json|error {
        string f = check req.getHeader("X-Forwarded-Authorization");
        return {"forwardedAuthorization": f};
    }
}

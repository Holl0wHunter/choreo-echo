import ballerina/http;

service / on new http:Listener(9090) {
    resource function get greeting(string name = "World") returns string {
        return "Hello, " + name + "!";
    }

    resource function get echo(string msg = "none") returns json {
        return {"message": msg, "len": msg.length()};
    }

    resource function get headers(http:Request req) returns json|error {
        string a = check req.getHeader("Authorization");
        string f = check req.getHeader("X-Forwarded-Authorization");
        return {"authorization": a, "forwardedAuthorization": f};
    }
}

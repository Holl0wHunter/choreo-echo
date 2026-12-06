import ballerina/http;

service / on new http:Listener(9090) {
    resource function get greeting(string name = "World") returns string {
        return "Hello, " + name + "!";
    }

    resource function get echo(string msg = "none") returns json {
        return {"message": msg, "len": msg.length()};
    }
}

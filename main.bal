import ballerina/http;
import ballerina/io;

listener http:Listener httpDefaultListener = http:getDefaultListener();

service / on httpDefaultListener {
    resource function get greet(string name) returns string {
        io:println(string `Hello ${name}`);
        return string `Hello ${name}`;
    }
}

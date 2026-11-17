# Scopes

Scopes are regions of a program or application in which a variable exists. Variables with the same name in different scopes are different variables. All scopes work as structures, so you can use [structure functions](/structure-functions) like `structKeyExists(url, "name")` or their member function `url.keyExists("name")` counterpart. 

## Variables Scope

The default scope in CFML, see the [Variables Scope Guide](/variables-scope).

## Local Scope (var)



The local scope holds variables that only exist while a function runs. Each function call gets its own local scope, so local variables are not shared between calls or threads.

Declare a local variable with `var`, or by assigning to the `local` scope. Both of these create the same variable:

    function getTotal() {
        var total = 0;
        local.total = 0;
        return total;
    }

You can read a local variable with or without the `local.` prefix, whether it was declared with `local.` or with `var`. In the example above, `total` and `local.total` refer to the same variable.

As of CF9+ `var` no longer needs to be at the top of the function, and the `local.` scope keyword was added.

Inside a function, an unscoped assignment such as `total = 0` without `var` goes to the variables scope, not the local scope. 

When you read an unscoped variable inside a function, the local scope is checked before the arguments scope.

On ACF you can't use `var` to declare a variable with the same name as an argument, you'll get an error _"yourVariableName is already defined in argument scope."_. Use `local.name` if you need a local variable with the same name.

On Lucee, setting `this.localMode = "modern"` in Application.cfc makes unscoped assignments inside functions go to the local scope. ACF does not support this setting.

## CGI Scope

The CGI scope contains variables that are passed from the web server to the CFML server, see the [CGI Scope Guide](/cgi-scope) for more info.

## Application Scope

Variables defined within the application context, under an Application.cfc or Application.cfm - see [Application Scope in the Application guide](application#application-scope) for details.

## Session Scope

The session scope holds variables for a single user (browser) and persists across their requests until the session times out. Enable it in Application.cfc:

    this.sessionManagement = true;
    this.sessionTimeout = createTimeSpan(0, 0, 30, 0);

Then store and read values like any other scope:

    session.cartCount = 3;

If session management is not enabled, using the session scope throws an error.

The session scope always contains `sessionid`, `cfid`, `cftoken` and `urltoken`. Lucee also adds `lastvisit` and `timecreated`. It is recommended to initialize any session variables that your application uses in `onSessionStart` to avoid [scope injection](https://foundeo.com/security/guide/scope-injection/).

To end or secure a session use `sessionInvalidate()` and `sessionRotate()`. See the [Session Management Guide](/security-session-management) for more info.

## Request Scope

The request scope holds variables for the current request only. Unlike the variables scope, it is shared by every template, custom tag and component used during the request, so it is an easy way to pass data around without passing arguments:

    request.startTime = getTickCount();

The request scope is cleared automatically when the request ends, and each request has its own, so you typically don't need to lock it.

## Form Scope

If you submitted a HTML form to the server, all named form fields will available in form scope. Let's say we have

    <input type="text" name="username" />

then you can access it via

    <cfset username = Form.username>

## URL Scope

Every URL param can be accessed via the URL Scope like this:

    /?view=userlist&page=2&start=u&group=admin&mode=full

According to this URL given output could be the following:

    <cfoutput encodefor="html">
        You're looking at #URL.view#'s page #URL.page# in #URL.mode# mode
        <cfif structKeyExists(URL,'start')>
            Start with letter: #URL.start#
        </cfif>
    </cfoutput>

## Cookie Scope

The cookie scope contains the cookies the browser sent with the request:

    <cfif structKeyExists(cookie, "theme")>
        <cfset theme = cookie.theme>
    </cfif>

Assigning to the cookie scope sends a `Set-Cookie` header with no expiration, so the browser keeps the cookie until it is closed:

    cookie.theme = "dark";

Use [`cfcookie`](/cfcookie) to set attributes such as `expires`, `httponly`, `secure` and `samesite`:

    <cfcookie name="theme" value="dark" expires="30" httponly="true" secure="true">

By default cookie names are sent in uppercase (`THEME`). Use `cfcookie` with `preserveCase="true"` to keep the case you used. On ACF, bracket notation such as `cookie["theme"]` also preserves the case during assignment. Cookie values come from the client, so validate them, and treat as untrusted input before you use them.

## Server Scope

Variables defined in the sever scope persist for the duration of the server process, see the [Server Scope Guide](/server-scope) for more info.

## Unscoped Variable Handling

When you read a variable without a scope prefix, such as `id` instead of `url.id`, the engine searches the scopes in this order and uses the first match:

1. Local (inside a function)
2. Arguments (inside a function)
3. Thread local (inside `cfthread`)
4. Query (a column name inside a query loop)
5. Thread
6. Variables
7. CGI
8. Cffile
9. URL
10. Form
11. Cookie
12. Client

The scopes after Variables are called implicit scopes. Whether they are searched depends on the engine and its settings:

* **ACF**: since ColdFusion 2021 Update 13 and ColdFusion 2023 Update 7, `this.searchImplicitScopes` defaults to `false`, so the search stops at the Variables scope. See [searchImplicitScopes in ColdFusion](https://www.petefreitag.com/blog/cf-searchimplicitscopes/) for more info.
* **Lucee**: `this.scopeCascading` defaults to `"standard"`, which searches the implicit scopes. Set it to `"small"` to search only the Variables, URL and Form scopes, or `"strict"` to search only the Variables scope.

For example, with the URL `/page.cfm?id=5`:

    writeOutput(id);      // new ACF default: error "Variable ID is undefined." Lucee default: 5
    writeOutput(url.id);  // 5 on all engines

The search works the same way inside a function, after the Local and Arguments scopes are checked.

Unscoped assignments are different: `id = 1` always sets `variables.id` (or the thread local scope inside `cfthread`). It does not change `url.id`, even if that exists. Inside a function, an unscoped assignment also goes to the Variables scope unless you use `var` or `local.` (see [Local Scope](#local-scope-var)).

Always scope variables from the URL, Form, Cookie, CGI and Client scopes. Unscoped reads are slower, and they can let a request supply a value your code expected to come from another scope. See [scope injection](https://foundeo.com/security/guide/scope-injection/).

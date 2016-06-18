From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: conkeror broken
Date: Sat, 18 Jun 2016 22:42:53 +0000
Message-ID: <16320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16320
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
 $ conkeror 
JavaScript strict warning: resource://gre/modules/TelemetrySession.jsm, line 227: ReferenceError: reference to undefined property Cc['@mozilla.org/toolkit/crash-reporter;1']
JavaScript strict warning: resource://gre/components/TelemetryStartup.js, line 42: ReferenceError: reference to undefined property Cc['@mozilla.org/toolkit/crash-reporter;1']
JavaScript warning: file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js, line 224: flags argument of String.prototype.{search,match,replace} is deprecated
JavaScript warning: chrome://conkeror/content/coroutine.js, line 354: mutating the [[Prototype]] of an object will cause your code to run very slowly; instead create the object with the correct initial [[Prototype]] value using Object.create
JavaScript strict warning: chrome://conkeror/content/utils.js, line 207: SyntaxError: octal literals and octal escape sequences are deprecated
JavaScript strict warning: chrome://conkeror/content/utils.js, line 207: SyntaxError: octal literals and octal escape sequences are deprecated
JavaScript strict warning: chrome://conkeror/content/utils.js, line 207: SyntaxError: octal literals and octal escape sequences are deprecated
Error initializing.
SyntaxError: missing ] after element list
chrome://conkeror/content/utils.js:408
load1@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:108:17
application.prototype.load@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:160:25
application.prototype.require@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:230:13
@chrome://conkeror/content/interactive.js:9:1
load1@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:108:17
application.prototype.load@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:160:25
application.prototype.require@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:230:13
@chrome://conkeror/content/builtin-commands.js:10:1
load1@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:108:17
application.prototype.load@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:160:25
application.prototype.require@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:230:13
@chrome://conkeror/content/conkeror.js:27:1
load1@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:108:17
application.prototype.load@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:160:25
application.prototype.require@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:230:13
application@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/application.js:40:9
XPCOMUtils__getFactory/factory.createInstance@resource://gre/modules/XPCOMUtils.jsm:326:19
cmdline.prototype.handle@file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/command-line.js:20:24
JavaScript error: file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/command-line.js, line 23: TypeError: conkeror.handle_command_line is not a function
Console error: [JavaScript Warning: "SyntaxError: octal literals and octal escape sequences are deprecated" {file: "chrome://conkeror/content/utils.js" line: 207 column: 51 source: "    file.createUnique(Ci.nsIFile.NORMAL_FILE_TYPE, 0600);
"}]
  Category: chrome javascript
Console error: [JavaScript Warning: "SyntaxError: octal literals and octal escape sequences are deprecated" {file: "chrome://conkeror/content/utils.js" line: 207 column: 51 source: "    file.createUnique(Ci.nsIFile.NORMAL_FILE_TYPE, 0600);
"}]
  Category: chrome javascript
Console error: [JavaScript Warning: "SyntaxError: octal literals and octal escape sequences are deprecated" {file: "chrome://conkeror/content/utils.js" line: 207 column: 51 source: "    file.createUnique(Ci.nsIFile.NORMAL_FILE_TYPE, 0600);
"}]
  Category: chrome javascript
Console error: [JavaScript Error: "TypeError: conkeror.handle_command_line is not a function" {file: "file:///nix/store/vvpvdnahmmqip9gqnqjjz7mrcaszfqr6-conkeror-1.0pre-20160130/libexec/conkeror/components/command-line.js" line: 23}]
  Category: chrome javascript
JavaScript strict warning: resource://gre/modules/TelemetryEnvironment.jsm, line 515: ReferenceError: reference to undefined property this._environment._currentEnvironment.addons
Console error: [JavaScript Warning: "ReferenceError: reference to undefined property this._environment._currentEnvironment.addons" {file: "resource://gre/modules/TelemetryEnvironment.jsm" line: 515}]
  Category: chrome javascript
```
---
``` shell
$ nixos-version
16.09pre85363.886c03a (Flounder)
$ nix-env --version
nix-env (Nix) 1.11.2
$ nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion 
"16.09pre85363.886c03a"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16320

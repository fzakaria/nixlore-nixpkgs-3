From: "livnev" <livnev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: conkeror doesn't work
Date: Sun, 17 Feb 2019 19:15:27 +0000
Message-ID: <48285.c464496932@nixpkgs.nixlore.dev>
In-Reply-To: <48285@nixpkgs.nixlore.dev>
References: <48285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48285#issuecomment-464496932
X-GitHub-Login: livnev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the output has at least changed a bit:

```
JavaScript error: file:///nix/store/3qk2zr4h04sydzmsngc9b2a0vhny2qxp-conkeror-1.0.4/libexec/conkeror/components/application.js, line 164: SyntaxError: missing ) after catch
JavaScript error: file:///nix/store/3qk2zr4h04sydzmsngc9b2a0vhny2qxp-conkeror-1.0.4/libexec/conkeror/components/command-line.js, line 21: NS_ERROR_XPC_GS_RETURNED_FAILURE: Component returned failure code: 0x80570016 (NS_ERROR_XPC_GS_RETURNED_FAILURE) [nsIJSCID.getService]
JavaScript strict warning: resource://gre/modules/ProfileAge.jsm, line 201: ReferenceError: reference to undefined property "reset"
*** UTM:SVC TimerManager:registerTimer called after profile-before-change notification. Ignoring timer registration for id: telemetry_modules_ping
```

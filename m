From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lumo: init at 1.9.0-alpha
Date: Sat, 10 Nov 2018 03:23:46 +0000
Message-ID: <44076.c437554543@nixpkgs.nixlore.dev>
In-Reply-To: <44076@nixpkgs.nixlore.dev>
References: <44076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44076#issuecomment-437554543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44076&attempt_id=ea34c525-5173-4187-8c9a-9d7f290cffb3)

Attempted: lumo

Partial log (click to expand)
```
    at emitTwo (events.js:126:13)
    at ChildProcess.emit (events.js:214:7)
    at maybeClose (internal/child_process.js:915:16)
    at Process.ChildProcess._handle.onexit (internal/child_process.js:209:5)
(node:82372) UnhandledPromiseRejectionWarning: Unhandled promise rejection. This error originated either by throwing inside of an async function without a catch block, or by rejecting a promise which was not handled with .catch(). (rejection id: 1)
(node:82372) [DEP0018] DeprecationWarning: Unhandled promise rejections are deprecated. In the future, promise rejections that are not handled will terminate the Node.js process with a non-zero exit code.
### Compiling Macro Namespaces
scripts/aot-bundle-macros.sh: line 16: /private/tmp/nix-build-lumo-1.9.0.drv-0/lumo-1.9.0/build/lumo: No such file or directory
builder for '/nix/store/6z601a0hnqmkk1slzcn18xa7dlw1k05x-lumo-1.9.0.drv' failed with exit code 127
error: build of '/nix/store/6z601a0hnqmkk1slzcn18xa7dlw1k05x-lumo-1.9.0.drv' failed
```

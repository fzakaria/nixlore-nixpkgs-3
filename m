From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtwebkit: fix build on Darwin
Date: Sun, 18 Nov 2018 11:37:22 +0000
Message-ID: <50521.c439686162@nixpkgs.nixlore.dev>
In-Reply-To: <50521@nixpkgs.nixlore.dev>
References: <50521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50521#issuecomment-439686162
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50521&attempt_id=9f5e61fb-55be-4264-b7e8-4ad1888d8610)

Attempted: qt59.qtwebkit

Partial log (click to expand)
```
In file included from bindings/js/BindingState.h:35:
In file included from ../JavaScriptCore/runtime/Operations.h:28:
In file included from ../JavaScriptCore/runtime/JSFunctionInlines.h:29:
In file included from ../JavaScriptCore/runtime/Executable.h:39:
In file included from ../JavaScriptCore/parser/SourceCode.h:32:
../JavaScriptCore/parser/SourceProvider.h:58:18: warning: 'this' pointer cannot be null in well-defined C++ code; pointer may be assumed to always convert to true [-Wundefined-bool-conversion]
            if (!this) // Be defensive in release mode.
                ~^~~~
building of '/nix/store/72cb2f4iv999ij52m2cb3bz56k45z6f7-qtwebkit-5.9.1.drv' timed out after 3600 seconds
error: build of '/nix/store/72cb2f4iv999ij52m2cb3bz56k45z6f7-qtwebkit-5.9.1.drv' failed
```

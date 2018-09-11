From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebkit: Fixes modules src being subtly broken.
Date: Tue, 11 Sep 2018 01:51:32 +0000
Message-ID: <46383.c420119248@nixpkgs.nixlore.dev>
In-Reply-To: <46383@nixpkgs.nixlore.dev>
References: <46383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46383#issuecomment-420119248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46383&attempt_id=b4e6408c-6dd3-442c-bff5-e920ff5986c1)

Attempted: qt59.qtwebkit, qt56.qtwebkit, qt511.qtwebkit

Partial log (click to expand)
```
In file included from ../JavaScriptCore/runtime/Executable.h:39:
In file included from ../JavaScriptCore/parser/SourceCode.h:32:
../JavaScriptCore/parser/SourceProvider.h:58:18: warning: 'this' pointer cannot be null in well-defined C++ code; pointer may be assumed to always convert to true [-Wundefined-bool-conversion]
            if (!this) // Be defensive in release mode.
                ~^~~~
2 warnings generated.
compiling Modules/indexeddb/IDBLevelDBCoding.cpp
compiling Modules/indexeddb/IDBObjectStore.cpp
building of '/nix/store/69jik6c1c7f1z9wk5n675bpw19r4ly8g-qtwebkit-5.9.1.drv' timed out after 1800 seconds
error: build of '/nix/store/35whzvzamh730yz7pxd8sb2krv42y51s-qtwebkit-5.6.3.drv', '/nix/store/69jik6c1c7f1z9wk5n675bpw19r4ly8g-qtwebkit-5.9.1.drv', '/nix/store/6cb8n4maf0cmcfl9m0rz1jg7w0krav07-qtwebkit-5.212-alpha-01-26-2018.drv' failed
```

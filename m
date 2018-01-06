From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glib-networking: Fix glib-networking for macOS
Date: Sat, 06 Jan 2018 11:59:18 +0000
Message-ID: <33459.r87074097@nixpkgs.nixlore.dev>
In-Reply-To: <33459@nixpkgs.nixlore.dev>
References: <33459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33459#pullrequestreview-87074097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
[ 74%] Building CXX object libproxy/CMakeFiles/libproxy.dir/modules/pacrunner_webkit.cpp.o
/tmp/nix-build-libproxy-0.4.15.drv-0/source/libproxy/modules/pacrunner_webkit.cpp:27:10: fatal error: 'JavaScriptCore/JavaScriptCore.h' file not found
#include <JavaScriptCore/JavaScriptCore.h>
         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
make[2]: *** [libproxy/CMakeFiles/libproxy.dir/build.make:279: libproxy/CMakeFiles/libproxy.dir/modules/pacrunner_webkit.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1722: libproxy/CMakeFiles/libproxy.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for ‘/nix/store/mcpqha9yab78ynw5pgzq8x92w3jvmmd5-libproxy-0.4.15.drv’ failed with exit code 2
error: build of ‘/nix/store/mcpqha9yab78ynw5pgzq8x92w3jvmmd5-libproxy-0.4.15.drv’ failed
```

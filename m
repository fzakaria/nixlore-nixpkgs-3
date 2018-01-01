From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmr-stak: 2.1.0 -> 2.2.0
Date: Mon, 01 Jan 2018 11:53:09 +0000
Message-ID: <33241.r86060789@nixpkgs.nixlore.dev>
In-Reply-To: <33241@nixpkgs.nixlore.dev>
References: <33241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33241#pullrequestreview-86060789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin
```
/tmp/nix-build-xmr-stak-2.2.0.drv-0/source/xmrstak/jconf.cpp:282:2: error: unknown type name 'constexpr'
        constexpr int SSE2_BIT = 1 << 26;
        ^
fatal error: too many errors emitted, stopping now [-ferror-limit=]
12 warnings and 20 errors generated.
make[2]: *** [CMakeFiles/xmr-stak-backend.dir/build.make:63: CMakeFiles/xmr-stak-backend.dir/xmrstak/jconf.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:106: CMakeFiles/xmr-stak-backend.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for ‘/nix/store/0gqwp51adpqp5zsk2rc7fm4j06k6z4f1-xmr-stak-2.2.0.drv’ failed with exit code 2
error: build of ‘/nix/store/0gqwp51adpqp5zsk2rc7fm4j06k6z4f1-xmr-stak-2.2.0.drv’ failed
```

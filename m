From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Freeciv: enable on darwin
Date: Tue, 22 May 2018 01:18:07 +0000
Message-ID: <40904.c390832449@nixpkgs.nixlore.dev>
In-Reply-To: <40904@nixpkgs.nixlore.dev>
References: <40904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40904#issuecomment-390832449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40904&attempt_id=27613728-2098-45b1-8904-23924a9c0b5c)

Attempted: freeciv, gtk2

Partial log (click to expand)
```
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[3]: *** [Makefile:1305: freeciv-sdl] Error 1
make[3]: Leaving directory '/private/tmp/nix-build-freeciv-2.5.11.drv-0/freeciv-2.5.11/client'
make[2]: *** [Makefile:1460: all-recursive] Error 1
make[2]: Leaving directory '/private/tmp/nix-build-freeciv-2.5.11.drv-0/freeciv-2.5.11/client'
make[1]: *** [Makefile:817: all-recursive] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-freeciv-2.5.11.drv-0/freeciv-2.5.11'
make: *** [Makefile:721: all] Error 2
builder for '/nix/store/8jmf3hfswcnsvgq8jc6l2mizvvpkb3v8-freeciv-2.5.11.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/8jmf3hfswcnsvgq8jc6l2mizvvpkb3v8-freeciv-2.5.11.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL2: do not propagate private dependencies
Date: Tue, 12 Jun 2018 22:08:51 +0000
Message-ID: <41902.c396750513@nixpkgs.nixlore.dev>
In-Reply-To: <41902@nixpkgs.nixlore.dev>
References: <41902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41902#issuecomment-396750513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41902&attempt_id=c8a628d0-df43-40bb-9e37-ee94de67dd1d)

Attempted: SDL2

Partial log (click to expand)
```
/nix/store/35zxh0qrfgnwy3i1l43k5hclciszspj5-SDL2-2.0.8/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/35zxh0qrfgnwy3i1l43k5hclciszspj5-SDL2-2.0.8/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/35zxh0qrfgnwy3i1l43k5hclciszspj5-SDL2-2.0.8/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/35zxh0qrfgnwy3i1l43k5hclciszspj5-SDL2-2.0.8/lib/libSDL2-2.0.0.dylib: fixing dylib
/nix/store/35zxh0qrfgnwy3i1l43k5hclciszspj5-SDL2-2.0.8/lib/libSDL2-2.0.0.dylib: fixing dylib
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/v7gfx38dhviyqq5vkqdwsy8ppr1bb504-SDL2-2.0.8-dev/lib  /nix/store/v7gfx38dhviyqq5vkqdwsy8ppr1bb504-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/v7gfx38dhviyqq5vkqdwsy8ppr1bb504-SDL2-2.0.8-dev
/nix/store/v7gfx38dhviyqq5vkqdwsy8ppr1bb504-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/9gghkkqhn6v7dvpf2319qvrxkkw03vwr-bash-4.4-p19/bin/sh"
/nix/store/35zxh0qrfgnwy3i1l43k5hclciszspj5-SDL2-2.0.8
```

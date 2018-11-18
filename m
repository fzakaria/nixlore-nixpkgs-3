From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] harfbuzzFull: fix CoreText support
Date: Sun, 18 Nov 2018 22:47:45 +0000
Message-ID: <50608.c439733052@nixpkgs.nixlore.dev>
In-Reply-To: <50608@nixpkgs.nixlore.dev>
References: <50608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50608#issuecomment-439733052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50608&attempt_id=47c1fff8-bda7-497d-a379-ea85e81b7b5b)

Attempted: harfbuzzFull

Partial log (click to expand)
```
/nix/store/izyw0bbjm32s9lv26zr8hmi6s4pg9scn-harfbuzz-icu-1.9.0/lib/libharfbuzz-icu.0.dylib: fixing dylib
/nix/store/izyw0bbjm32s9lv26zr8hmi6s4pg9scn-harfbuzz-icu-1.9.0/lib/libharfbuzz-subset.0.dylib: fixing dylib
/nix/store/izyw0bbjm32s9lv26zr8hmi6s4pg9scn-harfbuzz-icu-1.9.0/lib/libharfbuzz-icu.0.dylib: fixing dylib
/nix/store/izyw0bbjm32s9lv26zr8hmi6s4pg9scn-harfbuzz-icu-1.9.0/lib/libharfbuzz-subset.0.dylib: fixing dylib
/nix/store/izyw0bbjm32s9lv26zr8hmi6s4pg9scn-harfbuzz-icu-1.9.0/lib/libharfbuzz-icu.0.dylib: fixing dylib
/nix/store/izyw0bbjm32s9lv26zr8hmi6s4pg9scn-harfbuzz-icu-1.9.0/lib/libharfbuzz-subset.0.dylib: fixing dylib
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7cj239y5rz52wk4sfzq7g93cw9kjckag-harfbuzz-icu-1.9.0-dev/lib  /nix/store/7cj239y5rz52wk4sfzq7g93cw9kjckag-harfbuzz-icu-1.9.0-dev/bin
patching script interpreter paths in /nix/store/7cj239y5rz52wk4sfzq7g93cw9kjckag-harfbuzz-icu-1.9.0-dev
/nix/store/izyw0bbjm32s9lv26zr8hmi6s4pg9scn-harfbuzz-icu-1.9.0
```

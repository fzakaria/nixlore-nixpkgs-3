From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: 0.9.0 -> 0.9.1
Date: Fri, 11 May 2018 11:15:34 +0000
Message-ID: <40335.c388335249@nixpkgs.nixlore.dev>
In-Reply-To: <40335@nixpkgs.nixlore.dev>
References: <40335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40335#issuecomment-388335249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40335&attempt_id=3c0bc995-0cfb-46a4-ad15-07b7f88d5007)

Attempted: kitty

Partial log (click to expand)
```
shrinking /nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1/lib/kitty/kittens/unicode_input/unicode_names.so
shrinking /nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1/lib/kitty/kittens/diff/diff_speedup.so
shrinking /nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1/lib/kitty/kitty/fast_data_types.so
shrinking /nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1/lib/kitty/kitty/glfw-x11.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1/lib  /nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1/bin
patching script interpreter paths in /nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1
/nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1/lib/kitty/kitty/launcher/kitty: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1...
/nix/store/xk4qgmdqh8gq0x7hp11pz9p0y9a71qfd-kitty-0.9.1
```

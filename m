From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Various work on broken packages
Date: Wed, 25 Apr 2018 06:33:59 +0000
Message-ID: <39465.c384175576@nixpkgs.nixlore.dev>
In-Reply-To: <39465@nixpkgs.nixlore.dev>
References: <39465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39465#issuecomment-384175576
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39465&attempt_id=83e0c0f6-5545-42ab-afea-9ce221feaef1)

Attempted: glibmm, gn, inkscape, libdvdnav, libmtp, live555, schroedinger

Partial log (click to expand)
```
   Compiling cssparser-macros v0.3.0
   Compiling cssparser v0.13.7
   Compiling kuchiki v0.6.0
   Compiling html-diff v0.0.6
building of '/nix/store/yrdzsljmnrfy5aknvy0djn75z3ryrs6z-rustc-1.25.0.drv' timed out after 4000 seconds
cannot build derivation '/nix/store/azl0im4i5plgca68vnppd8b43n0pjwq4-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l5qphvvvbw71y02wnfzwsiqyl33xa8k4-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/p91avcrllkpvynibyjgif4pr7s7kg8h0-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aag22d6jlyvslq4yl6yqv3k6wsy5kbyz-inkscape-0.92.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/6j0lwlhif57m01pl7wy30fg6bmg8hkgc-gn.drv', '/nix/store/aag22d6jlyvslq4yl6yqv3k6wsy5kbyz-inkscape-0.92.3.drv' failed
```

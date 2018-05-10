From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plank: init at 0.11.4
Date: Thu, 10 May 2018 11:21:03 +0000
Message-ID: <40153.c388026257@nixpkgs.nixlore.dev>
In-Reply-To: <40153@nixpkgs.nixlore.dev>
References: <40153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40153#issuecomment-388026257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40153&attempt_id=7b121c63-4f17-4d6b-91e5-0763e929f8a4)

Attempted: plank

Partial log (click to expand)
```
shrinking /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4/lib/plank/docklets/libdocklet-cpumonitor.so
shrinking /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4/lib/plank/docklets/libdocklet-desktop.so
shrinking /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4/lib/plank/docklets/libdocklet-trash.so
shrinking /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4/bin/.plank-wrapped
gzipping man pages under /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4/lib  /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4/bin
patching script interpreter paths in /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4
checking for references to /build in /nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4...
/nix/store/hj163vwsl479w1kj8v075szgqv036wa6-plank-0.11.4
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Palemoon: 27.9.2 -> 27.9.4
Date: Sun, 05 Aug 2018 22:13:45 +0000
Message-ID: <44502.c410552381@nixpkgs.nixlore.dev>
In-Reply-To: <44502@nixpkgs.nixlore.dev>
References: <44502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44502#issuecomment-410552381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44502&attempt_id=1fad8d8b-57d7-49f1-9267-194b900ae448)

Attempted: palemoon

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/fbicrvd3k5l5jwdhhbaa3dbs3cmcj5mj-libnotify-0.7.7/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/fbicrvd3k5l5jwdhhbaa3dbs3cmcj5mj-libnotify-0.7.7
shrinking /nix/store/fbicrvd3k5l5jwdhhbaa3dbs3cmcj5mj-libnotify-0.7.7/bin/notify-send
shrinking /nix/store/fbicrvd3k5l5jwdhhbaa3dbs3cmcj5mj-libnotify-0.7.7/lib/libnotify.so.4.0.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fbicrvd3k5l5jwdhhbaa3dbs3cmcj5mj-libnotify-0.7.7/lib  /nix/store/fbicrvd3k5l5jwdhhbaa3dbs3cmcj5mj-libnotify-0.7.7/bin
patching script interpreter paths in /nix/store/fbicrvd3k5l5jwdhhbaa3dbs3cmcj5mj-libnotify-0.7.7
checking for references to /build in /nix/store/fbicrvd3k5l5jwdhhbaa3dbs3cmcj5mj-libnotify-0.7.7...
cannot build derivation '/nix/store/i070b2f9n1q01q65iq1j3csvspdiq853-palemoon-27.9.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/i070b2f9n1q01q65iq1j3csvspdiq853-palemoon-27.9.4.drv' failed
```

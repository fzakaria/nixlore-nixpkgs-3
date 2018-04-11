From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_guake:_0.8.3_=E2=86=92_3.1.0?=
Date: Wed, 11 Apr 2018 20:01:59 +0000
Message-ID: <38642.c380577858@nixpkgs.nixlore.dev>
In-Reply-To: <38642@nixpkgs.nixlore.dev>
References: <38642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38642#issuecomment-380577858
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38642&attempt_id=524830d0-e84d-45dd-a7af-d3c96b3ad374)

Attempted: guake

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/yl4wsbr29a2v6bhw58z2n9gn477phwk8-vte-0.52.0/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/yl4wsbr29a2v6bhw58z2n9gn477phwk8-vte-0.52.0
shrinking /nix/store/yl4wsbr29a2v6bhw58z2n9gn477phwk8-vte-0.52.0/bin/vte-2.91
shrinking /nix/store/yl4wsbr29a2v6bhw58z2n9gn477phwk8-vte-0.52.0/lib/libvte-2.91.so.0.5200.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/yl4wsbr29a2v6bhw58z2n9gn477phwk8-vte-0.52.0/lib  /nix/store/yl4wsbr29a2v6bhw58z2n9gn477phwk8-vte-0.52.0/bin
patching script interpreter paths in /nix/store/yl4wsbr29a2v6bhw58z2n9gn477phwk8-vte-0.52.0
checking for references to /build in /nix/store/yl4wsbr29a2v6bhw58z2n9gn477phwk8-vte-0.52.0...
cannot build derivation '/nix/store/n8y7gik276hym5s8z4q3nyrvqg7ggnlk-guake-unstable-2018-04-11.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/n8y7gik276hym5s8z4q3nyrvqg7ggnlk-guake-unstable-2018-04-11.drv' failed
```

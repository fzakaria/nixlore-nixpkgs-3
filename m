From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Nethack cross
Date: Thu, 20 Sep 2018 18:08:23 +0000
Message-ID: <47023.c423280133@nixpkgs.nixlore.dev>
In-Reply-To: <47023@nixpkgs.nixlore.dev>
References: <47023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47023#issuecomment-423280133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47023&attempt_id=80ef8984-66f5-444a-9255-67a717656235)

Attempted: nethack-qt, nethack-x11, nethack

Partial log (click to expand)
```
shrinking /nix/store/ypkvxx2y2a8a9qlljfm83dgynkhzs7s9-nethack-qt-3.6.1/games/lib/nethackdir/nethack
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ypkvxx2y2a8a9qlljfm83dgynkhzs7s9-nethack-qt-3.6.1/libexec  /nix/store/ypkvxx2y2a8a9qlljfm83dgynkhzs7s9-nethack-qt-3.6.1/bin
patching script interpreter paths in /nix/store/ypkvxx2y2a8a9qlljfm83dgynkhzs7s9-nethack-qt-3.6.1
/nix/store/ypkvxx2y2a8a9qlljfm83dgynkhzs7s9-nethack-qt-3.6.1/games/nethack: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ypkvxx2y2a8a9qlljfm83dgynkhzs7s9-nethack-qt-3.6.1...
postPatchMkspecs
/nix/store/ypkvxx2y2a8a9qlljfm83dgynkhzs7s9-nethack-qt-3.6.1
/nix/store/lhw14zjdxqv0iwxlw9qgrzr24y92yy9n-nethack-x11-3.6.1
/nix/store/kkkk4v8ixbyzbsj86ab1aa3maq2vvs2z-nethack-3.6.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.8.1 -> 1.8.2
Date: Wed, 08 Aug 2018 21:05:14 +0000
Message-ID: <44758.c411552002@nixpkgs.nixlore.dev>
In-Reply-To: <44758@nixpkgs.nixlore.dev>
References: <44758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44758#issuecomment-411552002
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44758&attempt_id=d6a992bd-4790-4298-82b8-bb358faf9f48)

Attempted: libsixel

Partial log (click to expand)
```
shrinking /nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2/bin/sixel2png
shrinking /nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2/bin/img2sixel
shrinking /nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2/lib/libsixel.so.1.0.6
gzipping man pages under /nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2/share/man/
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2/lib  /nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2/bin
patching script interpreter paths in /nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2
/nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2/bin/libsixel-config: interpreter directive changed from "/bin/sh" to "/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2...
/nix/store/a7d20garq9xcgkzcdc504a1r91fi0sk2-libsixel-1.8.2
```

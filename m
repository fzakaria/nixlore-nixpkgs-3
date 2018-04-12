From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipset: 6.36 -> 6.38
Date: Thu, 12 Apr 2018 13:43:15 +0000
Message-ID: <38845.c380809613@nixpkgs.nixlore.dev>
In-Reply-To: <38845@nixpkgs.nixlore.dev>
References: <38845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38845#issuecomment-380809613
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38845&attempt_id=be2bca2e-0cb2-47b9-a8b5-2ca629834edd)

Attempted: ipset

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38
shrinking /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38/lib/libipset.so.11.1.0
shrinking /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38/sbin/ipset
gzipping man pages under /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38/lib  /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38/sbin
patching script interpreter paths in /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38
checking for references to /tmp/nix-build-ipset-6.38.drv-0 in /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38...
moving /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38/sbin/* to /nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38/bin
/nix/store/p1k7d2y5aa4haxlkkn2jadviwvl5plcc-ipset-6.38
```

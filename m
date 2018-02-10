From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openmpi: 1.10.7->3.0.0, add markuskowa as maintainer
Date: Sat, 10 Feb 2018 10:18:37 +0000
Message-ID: <34065.c364641252@nixpkgs.nixlore.dev>
In-Reply-To: <34065@nixpkgs.nixlore.dev>
References: <34065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34065#issuecomment-364641252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34065&attempt_id=28f8ea5a-779b-4a4f-a01c-0eece22f7758)

Partial log (click to expand)
```
shrinking /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0/lib/openmpi/mca_allocator_basic.so
shrinking /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0/lib/libmca_common_verbs.so.40.0.0
shrinking /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0/lib/libmca_common_sm.so.40.0.0
shrinking /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0/lib/libopen-pal.so.40.0.0
gzipping man pages under /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0/lib  /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0/bin
patching script interpreter paths in /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0
checking for references to /build in /nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0...
/nix/store/jxzvi5vawybgik3w6man2c4829503h2d-openmpi-3.0.0
```

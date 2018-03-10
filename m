From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: 2.6 -> 2.7
Date: Sat, 10 Mar 2018 02:27:13 +0000
Message-ID: <36721.c371995335@nixpkgs.nixlore.dev>
In-Reply-To: <36721@nixpkgs.nixlore.dev>
References: <36721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36721#issuecomment-371995335
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36721&attempt_id=792f5fc0-e653-49b0-8c49-3f1d88d8cfe2)

Partial log (click to expand)
```
-- Installing: /nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7/bin/x265
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7
shrinking /nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7/bin/x265
shrinking /nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7/lib/libx265.so.151
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7/lib  /nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7/bin
patching script interpreter paths in /nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7
checking for references to /build in /nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7...
/nix/store/s00485qx69qsl30vg73r4jkmngbjhcp1-x265-2.7
```

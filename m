From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uriparser: 0.9.0 backport to 18.09
Date: Wed, 07 Nov 2018 08:08:54 +0000
Message-ID: <49586.c436538724@nixpkgs.nixlore.dev>
In-Reply-To: <49586@nixpkgs.nixlore.dev>
References: <49586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49586#issuecomment-436538724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49586&attempt_id=aac00f6b-3fc6-4130-917d-c9b269331b23)

Attempted: uriparser, mumble, mxnet

Partial log (click to expand)
```
shrinking /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19/lib/libcelt0.so.0.11.0
shrinking /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19/lib/liblink.so
shrinking /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19/lib/libmanual.so
shrinking /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19/lib/libmumble.so.1.2.19
gzipping man pages under /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19/lib  /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19/bin
patching script interpreter paths in /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19
checking for references to /build in /nix/store/i809ifbyp37878b83sxcf2lw55mg52mc-mumble-1.2.19...
error: build of '/nix/store/f69msjq3p2fvdwy8x2m5bqir4v93gzwb-mxnet-1.2.1.drv' failed
```

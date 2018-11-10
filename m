From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uriparser: 0.9.0 backport to 18.09
Date: Sat, 10 Nov 2018 01:57:21 +0000
Message-ID: <49586.c437549131@nixpkgs.nixlore.dev>
In-Reply-To: <49586@nixpkgs.nixlore.dev>
References: <49586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49586#issuecomment-437549131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49586&attempt_id=a255d617-d191-4ef3-95fb-6457700dd985)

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

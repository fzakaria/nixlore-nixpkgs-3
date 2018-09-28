From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drone: 0.8.5 -> 0.8.6
Date: Fri, 28 Sep 2018 18:07:26 +0000
Message-ID: <47470.c425520270@nixpkgs.nixlore.dev>
In-Reply-To: <47470@nixpkgs.nixlore.dev>
References: <47470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47470#issuecomment-425520270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47470&attempt_id=a32e1820-62f4-4e0b-bd04-f10b31b45ea0)

Attempted: drone

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/gv1ai9kr1i0wyzs622rrljgsxnb3sv6h-drone.io-0.8.6-20180727-c481507-bin
shrinking /nix/store/gv1ai9kr1i0wyzs622rrljgsxnb3sv6h-drone.io-0.8.6-20180727-c481507-bin/bin/drone-server
shrinking /nix/store/gv1ai9kr1i0wyzs622rrljgsxnb3sv6h-drone.io-0.8.6-20180727-c481507-bin/bin/drone-agent
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gv1ai9kr1i0wyzs622rrljgsxnb3sv6h-drone.io-0.8.6-20180727-c481507-bin/bin
patching script interpreter paths in /nix/store/gv1ai9kr1i0wyzs622rrljgsxnb3sv6h-drone.io-0.8.6-20180727-c481507-bin
checking for references to /build in /nix/store/gv1ai9kr1i0wyzs622rrljgsxnb3sv6h-drone.io-0.8.6-20180727-c481507-bin...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/gv1ai9kr1i0wyzs622rrljgsxnb3sv6h-drone.io-0.8.6-20180727-c481507-bin
```

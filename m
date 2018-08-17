From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folly: 2018.07.09.00 -> 2018.08.13.00
Date: Fri, 17 Aug 2018 10:12:45 +0000
Message-ID: <45230.c413821436@nixpkgs.nixlore.dev>
In-Reply-To: <45230@nixpkgs.nixlore.dev>
References: <45230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45230#issuecomment-413821436
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45230&attempt_id=010df3fd-e772-4757-9a94-90356e465c2c)

Attempted: folly

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/052l0ywkaszl68m9lvm1a6z1idwgzj93-folly-2018.08.13.00
shrinking /nix/store/052l0ywkaszl68m9lvm1a6z1idwgzj93-folly-2018.08.13.00/lib/libfolly.so.57.0.0
shrinking /nix/store/052l0ywkaszl68m9lvm1a6z1idwgzj93-folly-2018.08.13.00/lib/libfollyinit.so.57.0.0
shrinking /nix/store/052l0ywkaszl68m9lvm1a6z1idwgzj93-folly-2018.08.13.00/lib/libfollybenchmark.so.57.0.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/052l0ywkaszl68m9lvm1a6z1idwgzj93-folly-2018.08.13.00/lib
patching script interpreter paths in /nix/store/052l0ywkaszl68m9lvm1a6z1idwgzj93-folly-2018.08.13.00
checking for references to /build in /nix/store/052l0ywkaszl68m9lvm1a6z1idwgzj93-folly-2018.08.13.00...
/nix/store/052l0ywkaszl68m9lvm1a6z1idwgzj93-folly-2018.08.13.00
```

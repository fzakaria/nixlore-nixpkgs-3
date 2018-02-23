From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 1.3.4 -> 1.4.0
Date: Fri, 23 Feb 2018 17:25:24 +0000
Message-ID: <35407.c368078550@nixpkgs.nixlore.dev>
In-Reply-To: <35407@nixpkgs.nixlore.dev>
References: <35407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35407#issuecomment-368078550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35407&attempt_id=8b132006-f2ce-4415-868f-2c752c167e2d)

Partial log (click to expand)
```
/private/tmp/nix-build-micro-1.4.0.drv-0
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/1974c0syzk74z8if9g8bw3r96rsvyzfc-micro-1.4.0-bin/bin
patching script interpreter paths in /nix/store/1974c0syzk74z8if9g8bw3r96rsvyzfc-micro-1.4.0-bin
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/rwcp0xydb0h7ni3rcyv2dhb0zn0vn9k1-micro-1.4.0
/nix/store/rwcp0xydb0h7ni3rcyv2dhb0zn0vn9k1-micro-1.4.0/share/go/src/github.com/zyedidia/micro/cmd/micro/vendor/github.com/sergi/go-diff/scripts/lint.sh: interpreter directive changed from "/bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/rwcp0xydb0h7ni3rcyv2dhb0zn0vn9k1-micro-1.4.0/share/go/src/github.com/zyedidia/micro/cmd/micro/vendor/github.com/zyedidia/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/bash"
/nix/store/1974c0syzk74z8if9g8bw3r96rsvyzfc-micro-1.4.0-bin
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 1.3.4 -> 1.4.0
Date: Fri, 23 Feb 2018 17:26:21 +0000
Message-ID: <35407.c368078857@nixpkgs.nixlore.dev>
In-Reply-To: <35407@nixpkgs.nixlore.dev>
References: <35407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35407#issuecomment-368078857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35407&attempt_id=f5a6f549-bfb9-40a8-891c-1904a75ece96)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/axqc4c43b181avbhxlv6mzwyqrn6xava-micro-1.4.0-bin/bin
patching script interpreter paths in /nix/store/axqc4c43b181avbhxlv6mzwyqrn6xava-micro-1.4.0-bin
checking for references to /build in /nix/store/axqc4c43b181avbhxlv6mzwyqrn6xava-micro-1.4.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/i35f03gwkv6clw6x7spb8dqk2vzxd2ja-micro-1.4.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/i35f03gwkv6clw6x7spb8dqk2vzxd2ja-micro-1.4.0
/nix/store/i35f03gwkv6clw6x7spb8dqk2vzxd2ja-micro-1.4.0/share/go/src/github.com/zyedidia/micro/cmd/micro/vendor/github.com/sergi/go-diff/scripts/lint.sh: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/i35f03gwkv6clw6x7spb8dqk2vzxd2ja-micro-1.4.0/share/go/src/github.com/zyedidia/micro/cmd/micro/vendor/github.com/zyedidia/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/i35f03gwkv6clw6x7spb8dqk2vzxd2ja-micro-1.4.0...
/nix/store/axqc4c43b181avbhxlv6mzwyqrn6xava-micro-1.4.0-bin
```

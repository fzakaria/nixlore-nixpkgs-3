From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micro: 1.3.4 -> 1.4.0
Date: Fri, 23 Feb 2018 19:13:52 +0000
Message-ID: <35407.c368110267@nixpkgs.nixlore.dev>
In-Reply-To: <35407@nixpkgs.nixlore.dev>
References: <35407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35407#issuecomment-368110267
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35407&attempt_id=aeb31d2f-42c5-4e4d-987e-d0efb5db2d33)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/5pl6i0dfjh5xqxdzr0rz4hw27y0pp40r-micro-1.4.0-bin/bin 
patching script interpreter paths in /nix/store/5pl6i0dfjh5xqxdzr0rz4hw27y0pp40r-micro-1.4.0-bin
checking for references to /tmp/nix-build-micro-1.4.0.drv-0 in /nix/store/5pl6i0dfjh5xqxdzr0rz4hw27y0pp40r-micro-1.4.0-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/jb9zgxqjck6nwkyby6v633in2am67lrf-micro-1.4.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/jb9zgxqjck6nwkyby6v633in2am67lrf-micro-1.4.0
/nix/store/jb9zgxqjck6nwkyby6v633in2am67lrf-micro-1.4.0/share/go/src/github.com/zyedidia/micro/cmd/micro/vendor/github.com/zyedidia/pty/mktypes.bash: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/jb9zgxqjck6nwkyby6v633in2am67lrf-micro-1.4.0/share/go/src/github.com/zyedidia/micro/cmd/micro/vendor/github.com/sergi/go-diff/scripts/lint.sh: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /tmp/nix-build-micro-1.4.0.drv-0 in /nix/store/jb9zgxqjck6nwkyby6v633in2am67lrf-micro-1.4.0...
/nix/store/5pl6i0dfjh5xqxdzr0rz4hw27y0pp40r-micro-1.4.0-bin
```

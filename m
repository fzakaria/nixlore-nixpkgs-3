From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.6.11 -> 1.7.1
Date: Fri, 25 May 2018 13:01:09 +0000
Message-ID: <41078.c392050637@nixpkgs.nixlore.dev>
In-Reply-To: <41078@nixpkgs.nixlore.dev>
References: <41078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41078#issuecomment-392050637
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41078&attempt_id=9eb16ec5-4d0d-494e-ad0b-9ae6eacf752e)

Attempted: gopass

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/j6hzj0yx02vz88s7248sxxqb9xja5k8v-gopass-1.7.1-bin/bin
patching script interpreter paths in /nix/store/j6hzj0yx02vz88s7248sxxqb9xja5k8v-gopass-1.7.1-bin
checking for references to /build in /nix/store/j6hzj0yx02vz88s7248sxxqb9xja5k8v-gopass-1.7.1-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/rcp2b4rvxijk0shfh6bgakmy46yrvmb3-gopass-1.7.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/rcp2b4rvxijk0shfh6bgakmy46yrvmb3-gopass-1.7.1
/nix/store/rcp2b4rvxijk0shfh6bgakmy46yrvmb3-gopass-1.7.1/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkall.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/rcp2b4rvxijk0shfh6bgakmy46yrvmb3-gopass-1.7.1/share/go/src/github.com/justwatchcom/gopass/vendor/golang.org/x/sys/unix/mkerrors.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/rcp2b4rvxijk0shfh6bgakmy46yrvmb3-gopass-1.7.1...
/nix/store/j6hzj0yx02vz88s7248sxxqb9xja5k8v-gopass-1.7.1-bin
```

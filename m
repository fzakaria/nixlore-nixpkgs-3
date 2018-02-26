From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] convmv: 1.15 -> 2.04
Date: Mon, 26 Feb 2018 02:07:22 +0000
Message-ID: <35600.c368369893@nixpkgs.nixlore.dev>
In-Reply-To: <35600@nixpkgs.nixlore.dev>
References: <35600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35600#issuecomment-368369893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35600&attempt_id=b6cea8d9-af4f-445e-a54e-51e63986a857)

Partial log (click to expand)
```
cp convmv.1.gz /nix/store/hk8bs82jaddcgsk6ppxjsvib9yjdcdc2-convmv-2.04/share/man/man1/
install -m 755 convmv /nix/store/hk8bs82jaddcgsk6ppxjsvib9yjdcdc2-convmv-2.04/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hk8bs82jaddcgsk6ppxjsvib9yjdcdc2-convmv-2.04
gzipping man pages under /nix/store/hk8bs82jaddcgsk6ppxjsvib9yjdcdc2-convmv-2.04/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hk8bs82jaddcgsk6ppxjsvib9yjdcdc2-convmv-2.04/bin
patching script interpreter paths in /nix/store/hk8bs82jaddcgsk6ppxjsvib9yjdcdc2-convmv-2.04
checking for references to /build in /nix/store/hk8bs82jaddcgsk6ppxjsvib9yjdcdc2-convmv-2.04...
/nix/store/hk8bs82jaddcgsk6ppxjsvib9yjdcdc2-convmv-2.04
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] mtools 4.0.18 -> 4.0.21
Date: Wed, 28 Nov 2018 03:23:35 +0000
Message-ID: <51159.c442305473@nixpkgs.nixlore.dev>
In-Reply-To: <51159@nixpkgs.nixlore.dev>
References: <51159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51159#issuecomment-442305473
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51159&attempt_id=82460448-defb-4499-a90f-bc13515c07dd)

Attempted: mtools

Partial log (click to expand)
```
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21/bin
patching script interpreter paths in /nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21
/nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/xffffv3ddjqv745v190y44jxxf2rnxfr-mtools-4.0.21
```

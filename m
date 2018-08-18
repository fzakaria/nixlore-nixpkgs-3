From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: disable hardware-specific code
Date: Sat, 18 Aug 2018 11:57:24 +0000
Message-ID: <45299.c414052928@nixpkgs.nixlore.dev>
In-Reply-To: <45299@nixpkgs.nixlore.dev>
References: <45299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45299#issuecomment-414052928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45299&attempt_id=76973dee-da54-4730-b7c8-d4c1a06be6bd)

Attempted: gf2x

Partial log (click to expand)
```
make[2]: Entering directory '/private/tmp/nix-build-gf2x-1.2.drv-0/gf2x-1.2/tests'
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gf2x-1.2.drv-0/gf2x-1.2/tests'
make[1]: Leaving directory '/private/tmp/nix-build-gf2x-1.2.drv-0/gf2x-1.2/tests'
post-installation fixup
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7pvdvljlhmzm0m95n62h9qm2sdri0bmc-gf2x-1.2/lib
patching script interpreter paths in /nix/store/7pvdvljlhmzm0m95n62h9qm2sdri0bmc-gf2x-1.2
/nix/store/7pvdvljlhmzm0m95n62h9qm2sdri0bmc-gf2x-1.2
```

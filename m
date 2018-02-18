From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fwupd: 1.0.5 update & cleanups
Date: Sun, 18 Feb 2018 21:08:33 +0000
Message-ID: <35065.c366547836@nixpkgs.nixlore.dev>
In-Reply-To: <35065@nixpkgs.nixlore.dev>
References: <35065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35065#issuecomment-366547836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35065&attempt_id=a1e4ec03-ed03-4fc8-9868-bf02864ee840)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z4vqsclbdzqixqy7hmhfkn2g5pl3ay77-nixos-test-driver
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4vqsclbdzqixqy7hmhfkn2g5pl3ay77-nixos-test-driver/lib  /nix/store/z4vqsclbdzqixqy7hmhfkn2g5pl3ay77-nixos-test-driver/bin
patching script interpreter paths in /nix/store/z4vqsclbdzqixqy7hmhfkn2g5pl3ay77-nixos-test-driver
/nix/store/z4vqsclbdzqixqy7hmhfkn2g5pl3ay77-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/sxd8aswa0x5l34v34wjl8zrk6d5sagcx-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/z4vqsclbdzqixqy7hmhfkn2g5pl3ay77-nixos-test-driver...
cannot build derivation '/nix/store/nvmqn14s87r3ly34lm5c1xsaz4jpzya3-nixos-test-driver-fwupd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3y25qqj8pb28c7w3mw98f5q7vwj0x329-vm-test-run-fwupd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3y25qqj8pb28c7w3mw98f5q7vwj0x329-vm-test-run-fwupd.drv' failed
```

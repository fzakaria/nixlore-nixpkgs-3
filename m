From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] webos: init novacom, novacomd, cmake-modules; add nixos service
Date: Tue, 20 Feb 2018 19:20:43 +0000
Message-ID: <30057.c367088594@nixpkgs.nixlore.dev>
In-Reply-To: <30057@nixpkgs.nixlore.dev>
References: <30057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30057#issuecomment-367088594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.30057&attempt_id=e91ffc48-fe5c-4ddd-83ee-d31b4c08ed0a)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yq84xsz1i14dcjvvwpq1l3v0mmbikj0g-nixos-test-driver
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yq84xsz1i14dcjvvwpq1l3v0mmbikj0g-nixos-test-driver/lib  /nix/store/yq84xsz1i14dcjvvwpq1l3v0mmbikj0g-nixos-test-driver/bin
patching script interpreter paths in /nix/store/yq84xsz1i14dcjvvwpq1l3v0mmbikj0g-nixos-test-driver
/nix/store/yq84xsz1i14dcjvvwpq1l3v0mmbikj0g-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/fcb8ic4792clqckbb30xk0qa56gps6ya-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/yq84xsz1i14dcjvvwpq1l3v0mmbikj0g-nixos-test-driver...
cannot build derivation '/nix/store/mz32byg1ii2543vnfxfjvxyff5g743d1-nixos-test-driver-novacomd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3ispid5iv55ph2x1gpa9lpxrpfyijdxv-vm-test-run-novacomd.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3ispid5iv55ph2x1gpa9lpxrpfyijdxv-vm-test-run-novacomd.drv' failed
```

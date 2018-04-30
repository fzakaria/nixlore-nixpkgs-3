From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.31.1 -> 2.32
Date: Mon, 30 Apr 2018 20:23:26 +0000
Message-ID: <37814.c385517406@nixpkgs.nixlore.dev>
In-Reply-To: <37814@nixpkgs.nixlore.dev>
References: <37814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37814#issuecomment-385517406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37814&attempt_id=86dcfbfa-bf13-4af7-bf9d-3d4899badcfb)

Attempted: tests.systemd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6pd6v5x5n81g96w0r9ysb393n5nxazdl-nixos-test-driver
strip is /nix/store/sp20jsyax3nv6g16ybyn01lhvz6qjy6l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6pd6v5x5n81g96w0r9ysb393n5nxazdl-nixos-test-driver/lib  /nix/store/6pd6v5x5n81g96w0r9ysb393n5nxazdl-nixos-test-driver/bin
patching script interpreter paths in /nix/store/6pd6v5x5n81g96w0r9ysb393n5nxazdl-nixos-test-driver
/nix/store/6pd6v5x5n81g96w0r9ysb393n5nxazdl-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/64fhhgsfab7yvnksn15dyzmvhy99ng5m-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/6pd6v5x5n81g96w0r9ysb393n5nxazdl-nixos-test-driver...
cannot build derivation '/nix/store/4iifmmyy789dcq8mn0p62gqar4y8f3v3-nixos-test-driver-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p7x7i2la7sb0xd30hcfmcb02www8diwf-vm-test-run-systemd.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p7x7i2la7sb0xd30hcfmcb02www8diwf-vm-test-run-systemd.drv' failed
```

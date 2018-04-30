From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.31.1 -> 2.32
Date: Mon, 30 Apr 2018 23:22:53 +0000
Message-ID: <37814.c385557524@nixpkgs.nixlore.dev>
In-Reply-To: <37814@nixpkgs.nixlore.dev>
References: <37814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37814#issuecomment-385557524
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37814&attempt_id=0e831c70-7559-431d-ac41-2aed25b01504)

Attempted: tests.systemd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3k44jpapbbw2dk2vayn8rp5dnrqfj6p9-nixos-test-driver
strip is /nix/store/zfaw1lpb8v14qkay8yw82xkwxvpd6v5x-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3k44jpapbbw2dk2vayn8rp5dnrqfj6p9-nixos-test-driver/lib  /nix/store/3k44jpapbbw2dk2vayn8rp5dnrqfj6p9-nixos-test-driver/bin
patching script interpreter paths in /nix/store/3k44jpapbbw2dk2vayn8rp5dnrqfj6p9-nixos-test-driver
/nix/store/3k44jpapbbw2dk2vayn8rp5dnrqfj6p9-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/1gh1ik8hb4flw9wdah7crmblcc835j42-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/3k44jpapbbw2dk2vayn8rp5dnrqfj6p9-nixos-test-driver...
cannot build derivation '/nix/store/iqycnbz0c1p1hzij9i75zgx23k2mqzrb-nixos-test-driver-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r4fmrb7dlhv4p95h174lvcy12azxiwhx-vm-test-run-systemd.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/r4fmrb7dlhv4p95h174lvcy12azxiwhx-vm-test-run-systemd.drv' failed
```

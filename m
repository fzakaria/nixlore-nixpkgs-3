From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma5: 5.13.2 -> 5.13.4
Date: Thu, 09 Aug 2018 22:24:16 +0000
Message-ID: <44643.c411917353@nixpkgs.nixlore.dev>
In-Reply-To: <44643@nixpkgs.nixlore.dev>
References: <44643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44643#issuecomment-411917353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44643&attempt_id=65ad8fc3-587d-4259-86d9-48ecc5306dea)

Attempted: tests.plasma5

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/za2mry7kvlz919b21cq48xd82bb6s2gc-nixos-test-driver
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/za2mry7kvlz919b21cq48xd82bb6s2gc-nixos-test-driver/lib  /nix/store/za2mry7kvlz919b21cq48xd82bb6s2gc-nixos-test-driver/bin
patching script interpreter paths in /nix/store/za2mry7kvlz919b21cq48xd82bb6s2gc-nixos-test-driver
/nix/store/za2mry7kvlz919b21cq48xd82bb6s2gc-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/mbmf1j17gadvxi9rrr8rzj0iqnb8xxyp-perl-5.24.4/bin/perl -w"
checking for references to /build in /nix/store/za2mry7kvlz919b21cq48xd82bb6s2gc-nixos-test-driver...
cannot build derivation '/nix/store/v1923amb6nrrb4djc3lgyk1g0jm1y88a-nixos-test-driver-plasma5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/63mk8400cdp1zwjsd7ml8rhy2hh9nlcl-vm-test-run-plasma5.drv': 1 dependencies couldn't be built
error: build of '/nix/store/63mk8400cdp1zwjsd7ml8rhy2hh9nlcl-vm-test-run-plasma5.drv' failed
```

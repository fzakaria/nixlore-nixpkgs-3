From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] util-linux: 2.31.1 -> 2.32
Date: Mon, 30 Apr 2018 01:21:39 +0000
Message-ID: <37814.c385297988@nixpkgs.nixlore.dev>
In-Reply-To: <37814@nixpkgs.nixlore.dev>
References: <37814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37814#issuecomment-385297988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37814&attempt_id=2f1a939b-3df3-4519-99d2-d14644da00c8)

Attempted: tests.systemd

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/l1w9hq3hl911y7isackmwij3fvlm9vyb-nixos-test-driver
strip is /nix/store/a8dd4rd03jylyb82ndx5r9f4rjp0nprn-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l1w9hq3hl911y7isackmwij3fvlm9vyb-nixos-test-driver/lib  /nix/store/l1w9hq3hl911y7isackmwij3fvlm9vyb-nixos-test-driver/bin
patching script interpreter paths in /nix/store/l1w9hq3hl911y7isackmwij3fvlm9vyb-nixos-test-driver
/nix/store/l1w9hq3hl911y7isackmwij3fvlm9vyb-nixos-test-driver/bin/.nixos-test-driver-wrapped: interpreter directive changed from " /somewhere/perl -w" to "/nix/store/kfi0h0903cask6dfcjssx60wx6jf0wk5-perl-5.24.3/bin/perl -w"
checking for references to /build in /nix/store/l1w9hq3hl911y7isackmwij3fvlm9vyb-nixos-test-driver...
cannot build derivation '/nix/store/aayh3q7j7ah3xwjnfk6x1k0wqzkj7hs4-nixos-test-driver-systemd.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/blawaysbx0k49pnvwjpzcsk0wdhq6grw-vm-test-run-systemd.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/blawaysbx0k49pnvwjpzcsk0wdhq6grw-vm-test-run-systemd.drv' failed
```

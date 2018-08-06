From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: 8.1 -> 8.1.1
Date: Mon, 06 Aug 2018 18:37:03 +0000
Message-ID: <44564.c410808984@nixpkgs.nixlore.dev>
In-Reply-To: <44564@nixpkgs.nixlore.dev>
References: <44564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44564#issuecomment-410808984
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44564&attempt_id=2526f864-8584-4d38-80db-bd9196d2b116)

Attempted: gdb

Partial log (click to expand)
```
make[3]: Leaving directory '/private/tmp/nix-build-gdb-8.1.1.drv-0/gdb-8.1.1/gdb'
make[2]: Leaving directory '/private/tmp/nix-build-gdb-8.1.1.drv-0/gdb-8.1.1/gdb'
make[1]: Nothing to be done for 'install-target'.
make[1]: Leaving directory '/private/tmp/nix-build-gdb-8.1.1.drv-0/gdb-8.1.1'
removed '/nix/store/35bfg1b2i8zw2lk815mgrnqr16cgi6mk-gdb-8.1.1/share/info/bfd.info'
post-installation fixup
gzipping man pages under /nix/store/35bfg1b2i8zw2lk815mgrnqr16cgi6mk-gdb-8.1.1/share/man/
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/35bfg1b2i8zw2lk815mgrnqr16cgi6mk-gdb-8.1.1/bin
patching script interpreter paths in /nix/store/35bfg1b2i8zw2lk815mgrnqr16cgi6mk-gdb-8.1.1
```

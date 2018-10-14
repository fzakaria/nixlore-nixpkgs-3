From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.002 -> 4.004
Date: Sun, 14 Oct 2018 01:21:56 +0000
Message-ID: <48356.c429588514@nixpkgs.nixlore.dev>
In-Reply-To: <48356@nixpkgs.nixlore.dev>
References: <48356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48356#issuecomment-429588514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48356&attempt_id=7fad41df-ab7f-48d9-a395-077ac0113585)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004/bin/verilator_coverage_bin_dbg
gzipping man pages under /nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004/bin
patching script interpreter paths in /nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004
/nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
/nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
/nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/inx7qw2cxjhz23x7ibn7fj7mdryhr81h-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004...
/nix/store/vg7dbd1z5cmsyns49gy5iq76shynz70k-verilator-4.004
```

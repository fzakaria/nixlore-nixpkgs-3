From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.004 -> 4.006
Date: Sun, 18 Nov 2018 08:33:15 +0000
Message-ID: <50554.c439676251@nixpkgs.nixlore.dev>
In-Reply-To: <50554@nixpkgs.nixlore.dev>
References: <50554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50554#issuecomment-439676251
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50554&attempt_id=8604dc8e-4fe3-45cc-b226-2fdfb5368645)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006/bin/verilator_coverage_bin_dbg
gzipping man pages under /nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006/bin
patching script interpreter paths in /nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006
/nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
/nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/0ingn8cwwnl84i374hcl6nafsm2c5m2p-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006...
/nix/store/shl85fypg1m433rs988yqi1zysci64np-verilator-4.006
```

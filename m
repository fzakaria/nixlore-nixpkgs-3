From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 4.002 -> 4.004
Date: Sun, 14 Oct 2018 01:19:55 +0000
Message-ID: <48356.c429588442@nixpkgs.nixlore.dev>
In-Reply-To: <48356@nixpkgs.nixlore.dev>
References: <48356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48356#issuecomment-429588442
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48356&attempt_id=1ee13fd4-0098-4832-bb44-45268fe19534)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004/bin/verilator_bin
gzipping man pages under /nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004/bin
patching script interpreter paths in /nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004
/nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
/nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
/nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/zn273apzyinrd1cbrp6b8b3zgfwwl0s1-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004...
/nix/store/k0lbw72w5164rgnnqqp3pdnh4fv32rxd-verilator-4.004
```

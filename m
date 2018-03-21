From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.920 -> 3.922
Date: Wed, 21 Mar 2018 11:52:22 +0000
Message-ID: <37552.c374912015@nixpkgs.nixlore.dev>
In-Reply-To: <37552@nixpkgs.nixlore.dev>
References: <37552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37552#issuecomment-374912015
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37552&attempt_id=dc8c3835-77a0-4084-9b55-9a33e6e5bed4)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922/bin/verilator_bin
gzipping man pages under /nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922/bin
patching script interpreter paths in /nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922
/nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
/nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/icf1qhlpnbq1gag3x0dp2qsa0kkfvgan-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922...
/nix/store/hgbbjz00fdi8dp8vjx6w1s6w8gqc2dkx-verilator-3.922
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.920 -> 3.922
Date: Wed, 21 Mar 2018 11:52:32 +0000
Message-ID: <37552.c374912044@nixpkgs.nixlore.dev>
In-Reply-To: <37552@nixpkgs.nixlore.dev>
References: <37552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37552#issuecomment-374912044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37552&attempt_id=e89a0f36-6353-459f-ac5f-d24b87799c52)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922/bin/verilator_coverage_bin_dbg
gzipping man pages under /nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922/bin
patching script interpreter paths in /nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922
/nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
/nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ggb7k5x9855j10dz99467djx4rplg32b-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-verilator-3.922.drv-0 in /nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922...
/nix/store/fnypnfihpivkzgwrpi3g6r7ag5psfdim-verilator-3.922
```

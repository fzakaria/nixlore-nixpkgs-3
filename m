From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.922 -> 3.924
Date: Tue, 19 Jun 2018 04:43:14 +0000
Message-ID: <42202.c398272542@nixpkgs.nixlore.dev>
In-Reply-To: <42202@nixpkgs.nixlore.dev>
References: <42202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42202#issuecomment-398272542
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42202&attempt_id=481cad19-be0b-418e-920e-3269acaead25)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924/bin/verilator_bin
gzipping man pages under /nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924/bin
patching script interpreter paths in /nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924
/nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ffzbcnc5yc57sqzkznfb5f9dixqvkxkv-perl-5.24.3/bin/perl"
/nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ffzbcnc5yc57sqzkznfb5f9dixqvkxkv-perl-5.24.3/bin/perl"
/nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/ffzbcnc5yc57sqzkznfb5f9dixqvkxkv-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924...
/nix/store/8gfpdcqsb14lpjyxkw27qj5y6lccp93z-verilator-3.924
```

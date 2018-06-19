From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.922 -> 3.924
Date: Tue, 19 Jun 2018 04:42:40 +0000
Message-ID: <42202.c398272456@nixpkgs.nixlore.dev>
In-Reply-To: <42202@nixpkgs.nixlore.dev>
References: <42202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42202#issuecomment-398272456
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42202&attempt_id=ed9f9508-a01b-4dbf-bb21-1705bdd5ac6c)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924/bin/verilator_coverage_bin_dbg
gzipping man pages under /nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924/bin
patching script interpreter paths in /nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924
/nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g7d0b5cy74j6ma0i07lickdf2ngd59pa-perl-5.24.3/bin/perl"
/nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g7d0b5cy74j6ma0i07lickdf2ngd59pa-perl-5.24.3/bin/perl"
/nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g7d0b5cy74j6ma0i07lickdf2ngd59pa-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924...
/nix/store/gnmapahqvab762fi885bwhlfhxvpfs81-verilator-3.924
```

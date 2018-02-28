From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.900 -> 3.920
Date: Wed, 28 Feb 2018 06:22:36 +0000
Message-ID: <36083.c369134787@nixpkgs.nixlore.dev>
In-Reply-To: <36083@nixpkgs.nixlore.dev>
References: <36083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36083#issuecomment-369134787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36083&attempt_id=02663459-2d84-4e66-a433-9df54d54dadf)

Partial log (click to expand)
```
shrinking /nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920/bin/verilator_bin_dbg
gzipping man pages under /nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920/bin 
patching script interpreter paths in /nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920
/nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
/nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-verilator-3.920.drv-0 in /nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920...
/nix/store/j0sz8wy56xhm5agjgjrzy3r35qzyrb5s-verilator-3.920
```

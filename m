From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.926 -> 4.002
Date: Thu, 20 Sep 2018 09:47:44 +0000
Message-ID: <46946.c423117626@nixpkgs.nixlore.dev>
In-Reply-To: <46946@nixpkgs.nixlore.dev>
References: <46946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46946#issuecomment-423117626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46946&attempt_id=422ec6b3-dbda-487e-927c-1c5370b22b31)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002/bin/verilator_coverage_bin_dbg
gzipping man pages under /nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002/bin
patching script interpreter paths in /nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002
/nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002...
/nix/store/2jw6gg74c2fb0kgvchr1k9bdxf1r2ii8-verilator-4.002
```

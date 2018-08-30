From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.924 -> 3.926
Date: Thu, 30 Aug 2018 17:09:30 +0000
Message-ID: <45797.c417395338@nixpkgs.nixlore.dev>
In-Reply-To: <45797@nixpkgs.nixlore.dev>
References: <45797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45797#issuecomment-417395338
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45797&attempt_id=261ccd56-866c-4bcb-b4c1-94db02dce382)

Attempted: verilator

Partial log (click to expand)
```
shrinking /nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926/bin/verilator_bin
gzipping man pages under /nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926/bin
patching script interpreter paths in /nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926
/nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926/bin/verilator_profcfunc: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926/bin/verilator_coverage: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
/nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926/bin/verilator: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/q9ajsngf2w3r10dg7b1148wzq1avp4gj-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926...
/nix/store/dbwlahgbsa4111cpm3w2dnwpqgh01z2l-verilator-3.926
```

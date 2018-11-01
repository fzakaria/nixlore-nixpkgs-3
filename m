From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leveldb: 1.18 -> 1.20
Date: Thu, 01 Nov 2018 13:29:32 +0000
Message-ID: <49587.c435041101@nixpkgs.nixlore.dev>
In-Reply-To: <49587@nixpkgs.nixlore.dev>
References: <49587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49587#issuecomment-435041101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49587&attempt_id=cb26ba7a-618d-4a3d-af9e-322ce25d4920)

Attempted: leveldb

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20
shrinking /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20/lib/libleveldb.so.1.20
shrinking /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20/lib/libleveldb.so.1
shrinking /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20/lib/libleveldb.so
shrinking /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20/bin/leveldbutil
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20/lib  /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20/bin
patching script interpreter paths in /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20
checking for references to /build in /nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20...
/nix/store/7j3vwallyhqk82v1p8a46cnbgficjvm5-leveldb-1.20
```

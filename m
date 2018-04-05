From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mesos: fix on darwin by disabling java interface
Date: Thu, 05 Apr 2018 18:12:53 +0000
Message-ID: <38468.c379028270@nixpkgs.nixlore.dev>
In-Reply-To: <38468@nixpkgs.nixlore.dev>
References: <38468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38468#issuecomment-379028270
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38468&attempt_id=929edc73-dd79-4e4a-a684-280dd73ed185)

Attempted: leveldb

The following builds were skipped because they don't evaluate on aarch64-linux: mesos

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18
shrinking /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18/lib/libleveldb.so.1.18
shrinking /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18/lib/libleveldb.so.1
shrinking /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18/lib/libleveldb.so
shrinking /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18/bin/leveldbutil
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18/lib  /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18/bin
patching script interpreter paths in /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18
checking for references to /build in /nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18...
/nix/store/np7zbapb3cwsz2w2zvwcik0w015idjng-leveldb-1.18
```

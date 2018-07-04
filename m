From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ispc: llvm_4 -> llvm_6, fix luxcorerender
Date: Wed, 04 Jul 2018 04:51:05 +0000
Message-ID: <42977.c402362333@nixpkgs.nixlore.dev>
In-Reply-To: <42977@nixpkgs.nixlore.dev>
References: <42977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42977#issuecomment-402362333
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42977&attempt_id=4d38cb2e-dbf1-45da-b1b6-cf24ba36bbd2)

Attempted: llvm_6

The following builds were skipped because they don't evaluate on aarch64-linux: ispc, luxcorerender

Partial log (click to expand)
```
/nix/store/cdni9lk5qdl129d61956l82q4hgi1217-llvm-6.0.0-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2.7"
/nix/store/cdni9lk5qdl129d61956l82q4hgi1217-llvm-6.0.0-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/cdni9lk5qdl129d61956l82q4hgi1217-llvm-6.0.0-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/jyv8hdzj7s3mpax7calfvx1h55iznhs4-llvm-6.0.0-lib
shrinking /nix/store/jyv8hdzj7s3mpax7calfvx1h55iznhs4-llvm-6.0.0-lib/lib/libLLVM-6.0.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jyv8hdzj7s3mpax7calfvx1h55iznhs4-llvm-6.0.0-lib/lib
patching script interpreter paths in /nix/store/jyv8hdzj7s3mpax7calfvx1h55iznhs4-llvm-6.0.0-lib
checking for references to /build in /nix/store/jyv8hdzj7s3mpax7calfvx1h55iznhs4-llvm-6.0.0-lib...
/nix/store/iisdj6rfsqh6afs2mp9j7nhxjmpb24zv-llvm-6.0.0
```

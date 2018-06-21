From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_6: add patch to fix missing header
Date: Thu, 21 Jun 2018 16:53:36 +0000
Message-ID: <42332.c399171921@nixpkgs.nixlore.dev>
In-Reply-To: <42332@nixpkgs.nixlore.dev>
References: <42332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42332#issuecomment-399171921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42332&attempt_id=741fe887-990a-4f2a-a730-4e0df38796e9)

Attempted: llvm_6

Partial log (click to expand)
```
/nix/store/lnxv3kagq827kx6z9lljvscljsgdx0qi-llvm-6.0.0-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2.7"
/nix/store/lnxv3kagq827kx6z9lljvscljsgdx0qi-llvm-6.0.0-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/fh8z4sniyv18b4jf32f3gnn862bvwc3f-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/lnxv3kagq827kx6z9lljvscljsgdx0qi-llvm-6.0.0-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/dgavbpkpbhp2pwggqmi13sbiw3xs0azm-llvm-6.0.0-lib
shrinking /nix/store/dgavbpkpbhp2pwggqmi13sbiw3xs0azm-llvm-6.0.0-lib/lib/libLLVM-6.0.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dgavbpkpbhp2pwggqmi13sbiw3xs0azm-llvm-6.0.0-lib/lib
patching script interpreter paths in /nix/store/dgavbpkpbhp2pwggqmi13sbiw3xs0azm-llvm-6.0.0-lib
checking for references to /build in /nix/store/dgavbpkpbhp2pwggqmi13sbiw3xs0azm-llvm-6.0.0-lib...
/nix/store/rlhiknvp79yxkvx4kshxjkymqfd52kvk-llvm-6.0.0
```

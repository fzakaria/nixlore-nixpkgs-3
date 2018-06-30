From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1 (18.03 edition)
Date: Sat, 30 Jun 2018 18:22:33 +0000
Message-ID: <42825.c401557928@nixpkgs.nixlore.dev>
In-Reply-To: <42825@nixpkgs.nixlore.dev>
References: <42825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42825#issuecomment-401557928
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42825&attempt_id=d658199b-988e-41f5-8c8f-3e556b3c4875)

Attempted: llvm_6

Partial log (click to expand)
```
/nix/store/wkdgwflxv1adazbs6fwrsimjxirlxpj0-llvm-6.0.1-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/ff7mnr83nr700g6wp2svbaf5fkisb0f9-python-2.7.15/bin/python2.7"
/nix/store/wkdgwflxv1adazbs6fwrsimjxirlxpj0-llvm-6.0.1-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/ff7mnr83nr700g6wp2svbaf5fkisb0f9-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/wkdgwflxv1adazbs6fwrsimjxirlxpj0-llvm-6.0.1-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/n7p8qrdfr52lxvkiz9rndl2q485mqa3y-llvm-6.0.1-lib
shrinking /nix/store/n7p8qrdfr52lxvkiz9rndl2q485mqa3y-llvm-6.0.1-lib/lib/libLLVM-6.0.so
strip is /nix/store/ppn001bfygzlqx4h50n9zgxc3kqv2d6k-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7p8qrdfr52lxvkiz9rndl2q485mqa3y-llvm-6.0.1-lib/lib
patching script interpreter paths in /nix/store/n7p8qrdfr52lxvkiz9rndl2q485mqa3y-llvm-6.0.1-lib
checking for references to /build in /nix/store/n7p8qrdfr52lxvkiz9rndl2q485mqa3y-llvm-6.0.1-lib...
/nix/store/4byxvl1apxk6p6xgxlk50pd58v6n6k08-llvm-6.0.1
```

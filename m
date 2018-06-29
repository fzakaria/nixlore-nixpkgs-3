From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvm6: 6.0.0 -> 6.0.1
Date: Fri, 29 Jun 2018 19:48:49 +0000
Message-ID: <42747.c401456258@nixpkgs.nixlore.dev>
In-Reply-To: <42747@nixpkgs.nixlore.dev>
References: <42747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42747#issuecomment-401456258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42747&attempt_id=9be263b3-1a3f-406e-b1ab-c4665e11ba75)

Attempted: llvm_6

Partial log (click to expand)
```
/nix/store/p7nhz74sr408xm2a3hl1vazlhd2iqk38-llvm-6.0.1-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/0bxsz2pw8n2f11lwwxwwbb8cdzaw2l9j-python-2.7.15/bin/python2.7"
/nix/store/p7nhz74sr408xm2a3hl1vazlhd2iqk38-llvm-6.0.1-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/0bxsz2pw8n2f11lwwxwwbb8cdzaw2l9j-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/p7nhz74sr408xm2a3hl1vazlhd2iqk38-llvm-6.0.1-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/vhp581y1ckiqzixhjr9fgz6165d6vxhv-llvm-6.0.1-lib
shrinking /nix/store/vhp581y1ckiqzixhjr9fgz6165d6vxhv-llvm-6.0.1-lib/lib/libLLVM-6.0.so
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhp581y1ckiqzixhjr9fgz6165d6vxhv-llvm-6.0.1-lib/lib
patching script interpreter paths in /nix/store/vhp581y1ckiqzixhjr9fgz6165d6vxhv-llvm-6.0.1-lib
checking for references to /build in /nix/store/vhp581y1ckiqzixhjr9fgz6165d6vxhv-llvm-6.0.1-lib...
/nix/store/rij41z16vyh00lnhh5f4lvnc36l3788f-llvm-6.0.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ispc: llvm_4 -> llvm_6, fix luxcorerender
Date: Thu, 05 Jul 2018 14:42:09 +0000
Message-ID: <42977.c402745594@nixpkgs.nixlore.dev>
In-Reply-To: <42977@nixpkgs.nixlore.dev>
References: <42977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42977#issuecomment-402745594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42977&attempt_id=4ac5bde2-755f-4094-b102-277da86692db)

Attempted: llvm_6

The following builds were skipped because they don't evaluate on aarch64-linux: ispc, luxcorerender

Partial log (click to expand)
```
/nix/store/zn8yh3x3vg6ns8kcd3vx4i8zzsd0ykyr-llvm-6.0.1-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/0bxsz2pw8n2f11lwwxwwbb8cdzaw2l9j-python-2.7.15/bin/python2.7"
/nix/store/zn8yh3x3vg6ns8kcd3vx4i8zzsd0ykyr-llvm-6.0.1-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/0bxsz2pw8n2f11lwwxwwbb8cdzaw2l9j-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/zn8yh3x3vg6ns8kcd3vx4i8zzsd0ykyr-llvm-6.0.1-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/gvwpk9fy96l9zb8hkwqibp8d9hsqmr7w-llvm-6.0.1-lib
shrinking /nix/store/gvwpk9fy96l9zb8hkwqibp8d9hsqmr7w-llvm-6.0.1-lib/lib/libLLVM-6.0.so
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gvwpk9fy96l9zb8hkwqibp8d9hsqmr7w-llvm-6.0.1-lib/lib
patching script interpreter paths in /nix/store/gvwpk9fy96l9zb8hkwqibp8d9hsqmr7w-llvm-6.0.1-lib
checking for references to /build in /nix/store/gvwpk9fy96l9zb8hkwqibp8d9hsqmr7w-llvm-6.0.1-lib...
/nix/store/13hv0r9ik22sxsnh2538xdyq1bwga9dk-llvm-6.0.1
```

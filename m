From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_5: 5.0.1 -> 5.0.2
Date: Mon, 21 May 2018 10:39:12 +0000
Message-ID: <40875.c390618650@nixpkgs.nixlore.dev>
In-Reply-To: <40875@nixpkgs.nixlore.dev>
References: <40875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40875#issuecomment-390618650
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40875&attempt_id=f29be2b6-f505-4a86-a60e-9d46046bb6bf)

Attempted: llvm_5

Partial log (click to expand)
```
/nix/store/1q4hxdy0iwrdzd9mhdi77zi4fajdxqrk-llvm-5.0.2-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2.7"
/nix/store/1q4hxdy0iwrdzd9mhdi77zi4fajdxqrk-llvm-5.0.2-python/share/opt-viewer/opt-viewer.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2.7"
/nix/store/1q4hxdy0iwrdzd9mhdi77zi4fajdxqrk-llvm-5.0.2-python/share/opt-viewer/optrecord.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2.7"
checking for references to /build in /nix/store/1q4hxdy0iwrdzd9mhdi77zi4fajdxqrk-llvm-5.0.2-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/z4ycndahahwxy2r380v143lrqsn9pisl-llvm-5.0.2-lib
shrinking /nix/store/z4ycndahahwxy2r380v143lrqsn9pisl-llvm-5.0.2-lib/lib/libLLVM-5.0.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4ycndahahwxy2r380v143lrqsn9pisl-llvm-5.0.2-lib/lib
patching script interpreter paths in /nix/store/z4ycndahahwxy2r380v143lrqsn9pisl-llvm-5.0.2-lib
checking for references to /build in /nix/store/z4ycndahahwxy2r380v143lrqsn9pisl-llvm-5.0.2-lib...
```

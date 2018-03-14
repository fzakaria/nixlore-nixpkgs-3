From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm6: Build with support for the experimental WASM backend
Date: Wed, 14 Mar 2018 20:59:04 +0000
Message-ID: <37023.c373172635@nixpkgs.nixlore.dev>
In-Reply-To: <37023@nixpkgs.nixlore.dev>
References: <37023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37023#issuecomment-373172635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37023&attempt_id=b7bff707-6c98-453c-ad8b-c97fe3e20d7c)

Attempted: llvm_6

Partial log (click to expand)
```
/nix/store/bn03ymla34s46qvn3zq08vhjsdj58w2h-llvm-6.0.0-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python2.7"
/nix/store/bn03ymla34s46qvn3zq08vhjsdj58w2h-llvm-6.0.0-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/7phlwa2vs0vlxr2w9gvyr3bhl2a032ii-python-2.7.14/bin/python2.7"
checking for references to /build in /nix/store/bn03ymla34s46qvn3zq08vhjsdj58w2h-llvm-6.0.0-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/2kmaasryp132bhqb89iwvqv3zdzakbx6-llvm-6.0.0-lib
shrinking /nix/store/2kmaasryp132bhqb89iwvqv3zdzakbx6-llvm-6.0.0-lib/lib/libLLVM-6.0.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2kmaasryp132bhqb89iwvqv3zdzakbx6-llvm-6.0.0-lib/lib
patching script interpreter paths in /nix/store/2kmaasryp132bhqb89iwvqv3zdzakbx6-llvm-6.0.0-lib
checking for references to /build in /nix/store/2kmaasryp132bhqb89iwvqv3zdzakbx6-llvm-6.0.0-lib...
/nix/store/8h2g01myc71p3p9cs1fnn21axirnbfa2-llvm-6.0.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Thu, 02 Aug 2018 22:13:34 +0000
Message-ID: <44308.c410084449@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-410084449
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=a1363d6d-8feb-4bbf-8c0d-d997c3ab33fe)

Attempted: llvm

Partial log (click to expand)
```
/nix/store/bra6d1946a13q1bi5w28qxxbf2d6snnz-llvm-5.0.2-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/l3ggfcs45wa8n14j7hrgc2hfz3shhr36-python-2.7.15/bin/python2.7"
/nix/store/bra6d1946a13q1bi5w28qxxbf2d6snnz-llvm-5.0.2-python/share/opt-viewer/opt-viewer.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/l3ggfcs45wa8n14j7hrgc2hfz3shhr36-python-2.7.15/bin/python2.7"
/nix/store/bra6d1946a13q1bi5w28qxxbf2d6snnz-llvm-5.0.2-python/share/opt-viewer/optrecord.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/l3ggfcs45wa8n14j7hrgc2hfz3shhr36-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/bra6d1946a13q1bi5w28qxxbf2d6snnz-llvm-5.0.2-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/8kc5l7b19276rjawyca25yq55msd3sl4-llvm-5.0.2-lib
shrinking /nix/store/8kc5l7b19276rjawyca25yq55msd3sl4-llvm-5.0.2-lib/lib/libLLVM-5.0.so
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8kc5l7b19276rjawyca25yq55msd3sl4-llvm-5.0.2-lib/lib
patching script interpreter paths in /nix/store/8kc5l7b19276rjawyca25yq55msd3sl4-llvm-5.0.2-lib
checking for references to /build in /nix/store/8kc5l7b19276rjawyca25yq55msd3sl4-llvm-5.0.2-lib...
```

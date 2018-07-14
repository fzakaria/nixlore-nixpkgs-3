From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: fix darwin build
Date: Sat, 14 Jul 2018 19:47:54 +0000
Message-ID: <43526.c405045685@nixpkgs.nixlore.dev>
In-Reply-To: <43526@nixpkgs.nixlore.dev>
References: <43526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43526#issuecomment-405045685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43526&attempt_id=96ef4e29-548d-4405-bba1-39d4a39e54cb)

Attempted: z3

Partial log (click to expand)
```
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/gq8zj0d9wrp5gzyhlzpibppqp63ygi3i-z3-4.7.1-lib/lib
patching script interpreter paths in /nix/store/gq8zj0d9wrp5gzyhlzpibppqp63ygi3i-z3-4.7.1-lib
/nix/store/gq8zj0d9wrp5gzyhlzpibppqp63ygi3i-z3-4.7.1-lib/lib/libz3.dylib: fixing dylib
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/5d4h8aaqqjcwfim8f2xnv8snjfgz5w1f-z3-4.7.1-dev
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7sm6bvhlf3275k9dp3pqfx56p7dysz5-z3-4.7.1-python/lib
patching script interpreter paths in /nix/store/p7sm6bvhlf3275k9dp3pqfx56p7dysz5-z3-4.7.1-python
/nix/store/32gg8gzy2fzkjcrnrvmamxgvsd7av68q-z3-4.7.1
```

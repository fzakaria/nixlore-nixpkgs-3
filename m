From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epoxy: fix darwin build
Date: Sun, 18 Mar 2018 12:51:17 +0000
Message-ID: <37315.c373996212@nixpkgs.nixlore.dev>
In-Reply-To: <37315@nixpkgs.nixlore.dev>
References: <37315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37315#issuecomment-373996212
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37315&attempt_id=ae768c14-f90e-47ae-86b6-6b018f779e72)

Attempted: epoxy

Partial log (click to expand)
```
post-installation fixup
Patching '/nix/store/rl2svfg1946nrgjsrdp4547pm3cxix04-epoxy-1.5.0-dev/lib/pkgconfig/epoxy.pc' includedir to output /nix/store/rl2svfg1946nrgjsrdp4547pm3cxix04-epoxy-1.5.0-dev
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2j3c9y581yrvz5ym10rg1d5x0gzrvhs6-epoxy-1.5.0/lib
patching script interpreter paths in /nix/store/2j3c9y581yrvz5ym10rg1d5x0gzrvhs6-epoxy-1.5.0
/nix/store/2j3c9y581yrvz5ym10rg1d5x0gzrvhs6-epoxy-1.5.0/lib/libepoxy.0.dylib: fixing dylib
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rl2svfg1946nrgjsrdp4547pm3cxix04-epoxy-1.5.0-dev/lib
patching script interpreter paths in /nix/store/rl2svfg1946nrgjsrdp4547pm3cxix04-epoxy-1.5.0-dev
/nix/store/2j3c9y581yrvz5ym10rg1d5x0gzrvhs6-epoxy-1.5.0
```

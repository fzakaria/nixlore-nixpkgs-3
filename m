From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Fri, 25 May 2018 11:32:15 +0000
Message-ID: <41068.c392024832@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-392024832
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=2fd0c78d-744f-4f12-b168-8b31c859c2fa)

Attempted: haskellPackages.sbvPlugin, haskellPackages.z3, haskellPackages.copilot-sbv, cryptol, haskellPackages.ntha, solc, dotnetPackages.Dafny, seth, dotnetPackages.Boogie, boogie, z3, haskellPackages.linearEqSolver, souper, fstar, haskellPackages.cryptol, tlaps, isabelle, haskellPackages.sbv, cuter, haskellPackages.ez3, dafny, altcoins.seth

Partial log (click to expand)
```
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/d5w5fcr1v2k85a0w18mp0qkbfisa4xb4-ntha-0.1.3-data
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/d5w5fcr1v2k85a0w18mp0qkbfisa4xb4-ntha-0.1.3-data
checking for references to /build in /nix/store/d5w5fcr1v2k85a0w18mp0qkbfisa4xb4-ntha-0.1.3-data...
shrinking RPATHs of ELF executables and libraries in /nix/store/kf16wshymkwbq5i04fhhzfbwp8ys1hpy-ntha-0.1.3-doc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/kf16wshymkwbq5i04fhhzfbwp8ys1hpy-ntha-0.1.3-doc
checking for references to /build in /nix/store/kf16wshymkwbq5i04fhhzfbwp8ys1hpy-ntha-0.1.3-doc...
error: build of '/nix/store/q1r6aljqqm4ar9y9x7pi1rrhf04l2r4p-Boogie-unstable-2017-01-03.drv', '/nix/store/rwq7xr2vqm781j0mmas8x225qh1vfczz-Dafny-2.1.0.drv' failed
```

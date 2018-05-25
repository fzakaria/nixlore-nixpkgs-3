From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.6.0 -> 4.7.1
Date: Fri, 25 May 2018 11:47:27 +0000
Message-ID: <41068.c392028699@nixpkgs.nixlore.dev>
In-Reply-To: <41068@nixpkgs.nixlore.dev>
References: <41068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41068#issuecomment-392028699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41068&attempt_id=67a607a3-253e-40ed-ac06-8a48e99e98fa)

Attempted: solc, dotnetPackages.Dafny, seth, dotnetPackages.Boogie, boogie, z3, souper, fstar, cuter, dafny, altcoins.seth

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.sbvPlugin, haskellPackages.z3, haskellPackages.copilot-sbv, cryptol, haskellPackages.ntha, haskellPackages.linearEqSolver, haskellPackages.cryptol, tlaps, isabelle, haskellPackages.sbv, haskellPackages.ez3

Partial log (click to expand)
```
make[2]: Leaving directory '/build/mono-5.8.0.108/runtime'
make[1]: *** [Makefile:549: all-recursive] Error 1
make[1]: Leaving directory '/build/mono-5.8.0.108'
make: *** [Makefile:479: all] Error 2
builder for '/nix/store/5as7c4z3r4h9xjwl96r9jqcbs5fn1yzx-mono-5.8.0.108.drv' failed with exit code 2
cannot build derivation '/nix/store/jh587f41615yqg0zd1k69zvx9r8bdy2j-dotnetbuildhelpers.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lic42f6n9s8x0r5rj7yay23amckg1664-NUnit.Runners-2.6.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3j3ky26cwig40i3v1g1lz2590bnqrnjf-Boogie-unstable-2017-01-03.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vlsy07nhc0m375dh8gcgz32j2bh961x4-Dafny-2.1.0.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/3j3ky26cwig40i3v1g1lz2590bnqrnjf-Boogie-unstable-2017-01-03.drv', '/nix/store/kap02c2ky9qsz5mnd6dd4zgivbgc3rzm-fstar-0.9.6.0.drv', '/nix/store/vlsy07nhc0m375dh8gcgz32j2bh961x4-Dafny-2.1.0.drv' failed
```

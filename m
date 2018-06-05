From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pykdtree: init at 1.3.0
Date: Tue, 05 Jun 2018 12:01:17 +0000
Message-ID: <41355.c394683183@nixpkgs.nixlore.dev>
In-Reply-To: <41355@nixpkgs.nixlore.dev>
References: <41355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41355#issuecomment-394683183
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41355&attempt_id=924375d3-10b7-4946-b193-264e003e964c)

Attempted: pythonPackages.pykdtree, python3Packages.pykdtree

Partial log (click to expand)
```
pykdtree.test_tree.test1d_mask ... ok
pykdtree.test_tree.test1d_all_masked ... ok
pykdtree.test_tree.test3d_mask ... ok

----------------------------------------------------------------------
Ran 14 tests in 0.074s

OK
/nix/store/kazgrm1s9gkd184r17dwhh52mkc4g84h-python2.7-pykdtree-1.3.0
/nix/store/9fpaj3ic7kqfm1dbj2xw3kcwp316sqb9-python3.6-pykdtree-1.3.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.beaker: 1.8.0 -> 1.10.0
Date: Sun, 18 Nov 2018 01:09:45 +0000
Message-ID: <50537.c439659662@nixpkgs.nixlore.dev>
In-Reply-To: <50537@nixpkgs.nixlore.dev>
References: <50537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50537#issuecomment-439659662
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50537&attempt_id=9ba18059-308c-42ab-8109-16374af4426b)

Attempted: python27Packages.beaker, python27Packages.pyramid_beaker, python36Packages.beaker, python36Packages.pyramid_beaker

The following builds were skipped because they don't evaluate on aarch64-linux: pyload

Partial log (click to expand)
```
collected 36 items / 1 deselected

pyramid_beaker/tests.py ...................................              [100%]

=================== 35 passed, 1 deselected in 0.78 seconds ====================
pytestcachePhase
/nix/store/qqw1hpq0s1j8r0lfww862vrwga0472pd-python2.7-Beaker-1.10.0
/nix/store/82wj6qiddvvn07phbcnkfwsiyhrj5c6k-python2.7-pyramid_beaker-0.8
/nix/store/53866vxp0y818ays01dak64gyv0lcwjw-python3.6-Beaker-1.10.0
/nix/store/fmfbim5kjs8sak0lkyr74kgn4zl57m23-python3.6-pyramid_beaker-0.8
```

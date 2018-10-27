From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: fix attrname, add sagemath alias
Date: Sat, 27 Oct 2018 15:48:44 +0000
Message-ID: <49248.c433631777@nixpkgs.nixlore.dev>
In-Reply-To: <49248@nixpkgs.nixlore.dev>
References: <49248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49248#issuecomment-433631777
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49248&attempt_id=99eb24ec-6c59-40f2-b78e-9984db1caf86)

Attempted: sage

Partial log (click to expand)
```
    [15 tests, 0.14 s]
sage -t --long /nix/store/6xy4ap0vkgcziy6nalbsj4hdmzbf8z0h-sage-src-8.4/src/sage/modular/abvar/cuspidal_subgroup.py
    [66 tests, 0.86 s]
sage -t --long /nix/store/6xy4ap0vkgcziy6nalbsj4hdmzbf8z0h-sage-src-8.4/src/sage/modular/abvar/homology.py
    [95 tests, 1.01 s]
sage -t --long /nix/store/6xy4ap0vkgcziy6nalbsj4hdmzbf8z0h-sage-src-8.4/src/sage/modular/abvar/finite_subgroup.py
    [151 tests, 2.70 s]
building of '/nix/store/g4xgxwnikmr8zshbyrpfm5yxdj7lmg2s-sage-tests-8.4.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/ciqdwj7m7gv9adlpzdnx89wr31f408fx-sage-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/ciqdwj7m7gv9adlpzdnx89wr31f408fx-sage-8.4.drv' failed
```

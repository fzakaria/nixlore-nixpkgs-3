From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: add tkinter as matplotlib backend
Date: Sun, 25 Nov 2018 17:40:01 +0000
Message-ID: <51032.c441457926@nixpkgs.nixlore.dev>
In-Reply-To: <51032@nixpkgs.nixlore.dev>
References: <51032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51032#issuecomment-441457926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51032&attempt_id=d80c9404-9485-4094-bdf7-ec841b5837f5)

Attempted: sage

Partial log (click to expand)
```
sage -t --long /nix/store/fbsf0hqqqj1qj5wxj5mr2n5658f2nzy4-sage-src-8.4/src/sage/combinat/designs/orthogonal_arrays_find_recursive.pyx
    [60 tests, 12.30 s]
sage -t --long /nix/store/fbsf0hqqqj1qj5wxj5mr2n5658f2nzy4-sage-src-8.4/src/sage/combinat/designs/ext_rep.py
    [100 tests, 0.19 s]
sage -t --long /nix/store/fbsf0hqqqj1qj5wxj5mr2n5658f2nzy4-sage-src-8.4/src/sage/combinat/designs/designs_pyx.pyx
    [99 tests, 0.51 s]
sage -t --long /nix/store/fbsf0hqqqj1qj5wxj5mr2n5658f2nzy4-sage-src-8.4/src/sage/combinat/designs/database.py
building of '/nix/store/nsml5m478d3hsb1r9zci5hb50qaj28xh-sage-tests-8.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/fi98rvkv9fa88b5d59wjgkws1fh8dhf7-sage-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fi98rvkv9fa88b5d59wjgkws1fh8dhf7-sage-8.4.drv' failed
```

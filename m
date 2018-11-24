From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sage refactor
Date: Sat, 24 Nov 2018 23:20:36 +0000
Message-ID: <50998.c441403066@nixpkgs.nixlore.dev>
In-Reply-To: <50998@nixpkgs.nixlore.dev>
References: <50998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50998#issuecomment-441403066
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50998&attempt_id=57f4d1c8-f577-495a-bd46-c33359b6dbcc)

Attempted: sage

Partial log (click to expand)
```
    [41 tests, 0.03 s]
sage -t --long /nix/store/fbsf0hqqqj1qj5wxj5mr2n5658f2nzy4-sage-src-8.4/src/sage/misc/sage_input.py
    [735 tests, 0.29 s]
sage -t --long /nix/store/fbsf0hqqqj1qj5wxj5mr2n5658f2nzy4-sage-src-8.4/src/sage/misc/sage_timeit.py
    [44 tests, 1.08 s]
sage -t --long /nix/store/fbsf0hqqqj1qj5wxj5mr2n5658f2nzy4-sage-src-8.4/src/sage/misc/sage_unittest.py
    [88 tests, 0.45 s]
building of '/nix/store/ab3pzhz8n3c0l63g4yznhiihw7an3053-sage-tests-8.4.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/bxj63ipkgbqz834izspnhiy3d09ngpa1-sage-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bxj63ipkgbqz834izspnhiy3d09ngpa1-sage-8.4.drv' failed
```

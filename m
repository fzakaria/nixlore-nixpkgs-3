From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Fri, 16 Nov 2018 18:28:35 +0000
Message-ID: <50003.c439483534@nixpkgs.nixlore.dev>
In-Reply-To: <50003@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#issuecomment-439483534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50003&attempt_id=b63fe2c7-7765-4fb6-b986-ba528129c712)

Attempted: create-cycle-app, sage

Partial log (click to expand)
```
sage -t --long /nix/store/2wqxvpsn6fg2ajmpgsgmnqp2dzysfld2-sage-src-8.4/src/sage/combinat/designs/orthogonal_arrays_find_recursive.pyx
    [60 tests, 12.33 s]
sage -t --long /nix/store/2wqxvpsn6fg2ajmpgsgmnqp2dzysfld2-sage-src-8.4/src/sage/combinat/designs/ext_rep.py
    [100 tests, 0.19 s]
sage -t --long /nix/store/2wqxvpsn6fg2ajmpgsgmnqp2dzysfld2-sage-src-8.4/src/sage/combinat/designs/designs_pyx.pyx
    [99 tests, 0.51 s]
sage -t --long /nix/store/2wqxvpsn6fg2ajmpgsgmnqp2dzysfld2-sage-src-8.4/src/sage/combinat/designs/database.py
building of '/nix/store/gmgg0yqfgsxfl4hfi77gvcqhr6is42n7-sage-tests-8.4.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/k9d6hncrk9sqxr8ggimnc2rv8zxrx63q-sage-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k9d6hncrk9sqxr8ggimnc2rv8zxrx63q-sage-8.4.drv' failed
```

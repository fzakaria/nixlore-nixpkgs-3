From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Sat, 17 Nov 2018 00:32:02 +0000
Message-ID: <50003.c439569175@nixpkgs.nixlore.dev>
In-Reply-To: <50003@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#issuecomment-439569175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50003&attempt_id=828e6a82-2d35-4bd8-bd2f-3b7e86fce0e6)

Attempted: create-cycle-app, sage

Partial log (click to expand)
```
    [222 tests, 1.24 s]
sage -t --long /nix/store/2wqxvpsn6fg2ajmpgsgmnqp2dzysfld2-sage-src-8.4/src/sage/combinat/rigged_configurations/rc_crystal.py
    [84 tests, 7.83 s]
sage -t --long /nix/store/2wqxvpsn6fg2ajmpgsgmnqp2dzysfld2-sage-src-8.4/src/sage/combinat/rigged_configurations/rc_infinity.py
    [114 tests, 15.24 s]
sage -t --long /nix/store/2wqxvpsn6fg2ajmpgsgmnqp2dzysfld2-sage-src-8.4/src/sage/combinat/rigged_configurations/rigged_configuration_element.py
    [280 tests, 4.76 s]
building of '/nix/store/gmgg0yqfgsxfl4hfi77gvcqhr6is42n7-sage-tests-8.4.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/k9d6hncrk9sqxr8ggimnc2rv8zxrx63q-sage-8.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/k9d6hncrk9sqxr8ggimnc2rv8zxrx63q-sage-8.4.drv' failed
```

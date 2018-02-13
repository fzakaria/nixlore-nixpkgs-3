From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add plotinus and module
Date: Tue, 13 Feb 2018 22:12:31 +0000
Message-ID: <34919.c365422913@nixpkgs.nixlore.dev>
In-Reply-To: <34919@nixpkgs.nixlore.dev>
References: <34919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34919#issuecomment-365422913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34919&attempt_id=30a811c4-e539-4e30-bf40-a4416697929f)

Partial log (click to expand)
```
cannot build derivation '/nix/store/dydjbzki6lcy4wwf6j9y0888d59xkny5-system-units.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/js0vzg10aqwc4fsbbw8vma757m3x1qpm-user-units.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/agc6x6y3a3caxavkjskpdxjdf9p98i4s-etc.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4yha9rm09f3isry7mazv9ip141gbb41l-nixos-system-machine-18.03.git.8972d18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/4x3bind93i6fvl56hvrnmkf257magk2m-closure-info.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2b5v25dk2c8d25cq9gyxpjisf68ryx5q-run-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/afx7q3wdgia4k1npzc9w0mybhmc7xv1w-nixos-vm.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/axxmfsqxjys8nbkkaza8zlw6yk1iz833-nixos-test-driver-plotinus.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8xy3cag29chnh1sdyaw340c7kzfbh022-vm-test-run-plotinus.drv': 1 dependencies couldn't be built
error: build of '/nix/store/8xy3cag29chnh1sdyaw340c7kzfbh022-vm-test-run-plotinus.drv' failed
```

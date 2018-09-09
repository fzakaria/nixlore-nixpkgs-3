From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: 18.1.7 -> 18.1.8
Date: Sun, 09 Sep 2018 22:19:42 +0000
Message-ID: <46345.c419749176@nixpkgs.nixlore.dev>
In-Reply-To: <46345@nixpkgs.nixlore.dev>
References: <46345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46345#issuecomment-419749176
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46345&attempt_id=14d90e5e-64fb-4f01-83d3-98e3f113f24d)

Attempted: mesa

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/c89y55b94ny21dcvr6phkpk3px80q2iy-mesa-noglu-18.1.8-drivers/lib
patching script interpreter paths in /nix/store/c89y55b94ny21dcvr6phkpk3px80q2iy-mesa-noglu-18.1.8-drivers
checking for references to /build in /nix/store/c89y55b94ny21dcvr6phkpk3px80q2iy-mesa-noglu-18.1.8-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/dl0rg8il3kq0pdz54kly029azn0287zv-mesa-noglu-18.1.8-osmesa
shrinking /nix/store/dl0rg8il3kq0pdz54kly029azn0287zv-mesa-noglu-18.1.8-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/gsywj1aslzxxlgnarpl5h73f0fj0balx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dl0rg8il3kq0pdz54kly029azn0287zv-mesa-noglu-18.1.8-osmesa/lib
patching script interpreter paths in /nix/store/dl0rg8il3kq0pdz54kly029azn0287zv-mesa-noglu-18.1.8-osmesa
checking for references to /build in /nix/store/dl0rg8il3kq0pdz54kly029azn0287zv-mesa-noglu-18.1.8-osmesa...
/nix/store/6fkj883yfa3m63ni7kxabkrmwvcvpxdb-mesa-noglu-18.1.8
```

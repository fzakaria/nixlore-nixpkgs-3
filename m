From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.2 -> 1.12.3
Date: Mon, 19 Nov 2018 10:40:12 +0000
Message-ID: <50701.c439848461@nixpkgs.nixlore.dev>
In-Reply-To: <50701@nixpkgs.nixlore.dev>
References: <50701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50701#issuecomment-439848461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50701&attempt_id=6cd00dea-f4be-4e88-af77-d3e85212db89)

Attempted: libinput

Partial log (click to expand)
```
Reversed (or previously applied) patch detected!  Assume -R? [n]
Apply anyway? [n]
Skipping patch.
1 out of 1 hunk ignored -- saving rejects to file mesonbuild/compilers/compilers.py.rej
builder for '/nix/store/jd4rmqvf9axgx1w9x5knx9fdl9ma52pq-meson-0.48.2.drv' failed with exit code 1
cannot build derivation '/nix/store/n331h37xsl7ks8sd4jk0961f7vin775l-systemd-239.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x9znsf4lrp2lj8rynndlj4nw0pnhpws2-libgudev-232.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lapq75iqbqzzpzsyrsmhyz18jy5h7j0m-libwacom-0.31.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5pasl02jjfk3vr5vxa5f9a0qg7yhdq2c-libinput-1.12.3.drv': 3 dependencies couldn't be built
error: build of '/nix/store/5pasl02jjfk3vr5vxa5f9a0qg7yhdq2c-libinput-1.12.3.drv' failed
```

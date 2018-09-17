From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fixes grub1 installer tests
Date: Mon, 17 Sep 2018 04:50:18 +0000
Message-ID: <46769.c421889902@nixpkgs.nixlore.dev>
In-Reply-To: <46769@nixpkgs.nixlore.dev>
References: <46769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46769#issuecomment-421889902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46769&attempt_id=8f0c4ca2-caaf-4fe2-b1a0-caa928a9fe4a)

Attempted: grub

Partial log (click to expand)
```
fixed-output derivation produced path '/nix/store/hndhd3j2pkli6l31gar7042865q9jhlr-splashimage_help.patch' with sha256 hash '042kq2480kgavnpcm3z5xmg3ph8y3xx6nxd7dl8wkawlwp8qq2pl' instead of the expected hash '1lj3xh56wf1pdcf0fg585vmggrz7qqfzbhg91qv0rf4snf3ybfvr'
building '/nix/store/802fb90m20axfpv8i3ac51cb4gzngs7j-xfs_freeze.patch.drv'...

trying https://sources.debian.org/data/main/g/grub/0.97-73/debian/patches//xfs_freeze.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   812  100   812    0     0   8458      0 --:--:-- --:--:-- --:--:--  8458
fixed-output derivation produced path '/nix/store/cabx5xfy38637mgfyx7z7nyws522hb48-xfs_freeze.patch' with sha256 hash '0rvdy6w2yz1mkxka8kllkvwlhckf7ayx30lscy6wqi2vpm66j7gf' instead of the expected hash '1wqgj8ar4x4zwa37bj4a7kldiz5v92msigy3cv879nnk6sz4rmhg'
cannot build derivation '/nix/store/a2yhyv4k5px39xhi97sgrkgi51z45azw-grub-0.97-73.drv': 28 dependencies couldn't be built
error: build of '/nix/store/a2yhyv4k5px39xhi97sgrkgi51z45azw-grub-0.97-73.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildah: 0.12 -> 1.1
Date: Sun, 08 Jul 2018 11:17:53 +0000
Message-ID: <43197.c403280514@nixpkgs.nixlore.dev>
In-Reply-To: <43197@nixpkgs.nixlore.dev>
References: <43197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43197#issuecomment-403280514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43197&attempt_id=3ba7dd31-c1ae-4b5e-b1ed-bbdd7f606b2c)

Attempted: buildah

Partial log (click to expand)
```
trying https://github.com/projectatomic/buildah/archive/v1.1.tar.gz
copying path '/nix/store/386h84i8rwa5xhkfc88x5wyz3bb98xc8-lvm2-2.02.177' from 'https://cache.nixos.org'...
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   127    0   127    0     0   1104      0 --:--:-- --:--:-- --:--:--  1104
copying path '/nix/store/nw6783r7505s83dw5c9d3v9gp28i3n12-go-1.10.3' from 'https://cache.nixos.org'...
100 4154k    0 4154k    0     0  3493k      0 --:--:--  0:00:01 --:--:-- 20.0M
unpacking source archive /build/v1.1.tar.gz
cannot build derivation '/nix/store/xqrmhqpd8v0hiir29hlzj6l3l3nb3i0d-buildah-1.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/xqrmhqpd8v0hiir29hlzj6l3l3nb3i0d-buildah-1.1.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libunistring: 0.9.9 -> 0.9.10
Date: Thu, 31 May 2018 20:58:42 +0000
Message-ID: <41289.c393677908@nixpkgs.nixlore.dev>
In-Reply-To: <41289@nixpkgs.nixlore.dev>
References: <41289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41289#issuecomment-393677908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41289&attempt_id=40942ce5-1434-4ec9-a278-0d88f4ac7ecc)

Attempted: libunistring

Partial log (click to expand)
```
cannot build derivation '/nix/store/3ldqqxjcck4vi10kp1air49x2gff7fdw-perl-5.24.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/985rprbs5kbildmfilxqjv9arxzz91kx-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/wnxp2hpb7m9bi1lr4z5p55sfxgd49gcb-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vp8fcdvybsi861bbl0h20bkl8qigplb8-libkrb5-1.15.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4gwhbqhvgxyfsacmwjnp70jblp6idgjl-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n0vflnanh0hh2x1q86ymgq6bwp5vib91-nghttp2-1.32.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/87w3mbzpcpsyyr8d8azacjl14c3w6fpy-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/sifbzpbb0v43dfwl1xcxwdg82n23df5y-libunistring-0.9.10.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/mmmnb5x9r6wyjgmanp7b7k3r7ak6j67w-libunistring-0.9.10.drv': 4 dependencies couldn't be built
error: build of '/nix/store/mmmnb5x9r6wyjgmanp7b7k3r7ak6j67w-libunistring-0.9.10.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps-ng: 3.3.14 -> 3.3.15
Date: Thu, 31 May 2018 19:25:51 +0000
Message-ID: <41324.c393649058@nixpkgs.nixlore.dev>
In-Reply-To: <41324@nixpkgs.nixlore.dev>
References: <41324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41324#issuecomment-393649058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41324&attempt_id=15115260-6516-40d6-af81-f7de9113edd0)

Attempted: procps-ng

Partial log (click to expand)
```
cannot build derivation '/nix/store/985rprbs5kbildmfilxqjv9arxzz91kx-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/2z5vsgc3wrpagvqg5afcd85awgcdjgls-ncurses-6.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wnxp2hpb7m9bi1lr4z5p55sfxgd49gcb-openssl-1.0.2o.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vp8fcdvybsi861bbl0h20bkl8qigplb8-libkrb5-1.15.2.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4gwhbqhvgxyfsacmwjnp70jblp6idgjl-libssh2-1.8.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/n0vflnanh0hh2x1q86ymgq6bwp5vib91-nghttp2-1.32.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/87w3mbzpcpsyyr8d8azacjl14c3w6fpy-curl-7.60.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/h0zfnv1pziy4y1r34ivkwx3qx1y19w10-procps-ng-3.3.15.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ni86qa11kdbpv4ma85kyzji2b1qfj6lw-procps-3.3.15.drv': 5 dependencies couldn't be built
error: build of '/nix/store/ni86qa11kdbpv4ma85kyzji2b1qfj6lw-procps-3.3.15.drv' failed
```

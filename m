From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: 20160903-3.1 -> 20170329-3.1
Date: Tue, 27 Feb 2018 11:05:59 +0000
Message-ID: <35763.c368835959@nixpkgs.nixlore.dev>
In-Reply-To: <35763@nixpkgs.nixlore.dev>
References: <35763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35763#issuecomment-368835959
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35763&attempt_id=483a45b0-de04-4beb-afa2-6459ce92a910)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/27ynssd8l7ycwaznnl5bv69j6g12d5pd-pkg-config-0.29.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/lamd8ygp9v33wvjrgq1qblw7ia9jm4h8-ncurses-6.1.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/s5aizwn66yhyibxfh3d12xpd84z27lwi-openssl-1.0.2n.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/alblxqa7q6qjb1d7a4bqwhc8j3akzyz4-libkrb5-1.15.2.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/fnpcab60r0xdr7xwrpljyzpxvjz1zq6l-libssh2-1.8.0.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/bqbvihsg679f5hpzhxm5nhcvlbadyi2k-nghttp2-1.24.0.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/mw4xi7qa96dl9fh0gi1rkpxa1b6vinx1-curl-7.58.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/v2dpl83s70ij1hh394qj7nx2vxs165ml-libedit-20170329-3.1.tar.gz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/vicm6gniqf0q052r2qdmdblnkp4934wm-libedit-20170329-3.1.drv’: 4 dependencies couldn't be built
error: build of ‘/nix/store/vicm6gniqf0q052r2qdmdblnkp4934wm-libedit-20170329-3.1.drv’ failed
```

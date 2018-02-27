From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Tue, 27 Feb 2018 10:39:55 +0000
Message-ID: <35705.c368826431@nixpkgs.nixlore.dev>
In-Reply-To: <35705@nixpkgs.nixlore.dev>
References: <35705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35705#issuecomment-368826431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35705&attempt_id=1e83c0b4-4469-47c6-95d5-51388f0497ab)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/4wbj5ipf3v2ckm40ffrc8gsn2rs5fd0r-perl-5.24.3.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/27ynssd8l7ycwaznnl5bv69j6g12d5pd-pkg-config-0.29.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/s5aizwn66yhyibxfh3d12xpd84z27lwi-openssl-1.0.2n.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/alblxqa7q6qjb1d7a4bqwhc8j3akzyz4-libkrb5-1.15.2.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/fnpcab60r0xdr7xwrpljyzpxvjz1zq6l-libssh2-1.8.0.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/bqbvihsg679f5hpzhxm5nhcvlbadyi2k-nghttp2-1.24.0.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/mw4xi7qa96dl9fh0gi1rkpxa1b6vinx1-curl-7.58.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/2sf4lvm87jqmprbms7xqvql249yjlvv4-gdbm-1.14.1.tar.gz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/6yx35z2g1q9ayxmbx83jg7x985zf5d3g-gdbm-1.14.1.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/6yx35z2g1q9ayxmbx83jg7x985zf5d3g-gdbm-1.14.1.drv’ failed
```

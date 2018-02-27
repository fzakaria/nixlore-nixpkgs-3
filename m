From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpipeline: 1.4.1 -> 1.5.0
Date: Tue, 27 Feb 2018 11:02:10 +0000
Message-ID: <35795.c368834289@nixpkgs.nixlore.dev>
In-Reply-To: <35795@nixpkgs.nixlore.dev>
References: <35795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35795#issuecomment-368834289
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35795&attempt_id=64e50a74-ca79-4174-8503-195098382f74)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/4wbj5ipf3v2ckm40ffrc8gsn2rs5fd0r-perl-5.24.3.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/27ynssd8l7ycwaznnl5bv69j6g12d5pd-pkg-config-0.29.2.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/s5aizwn66yhyibxfh3d12xpd84z27lwi-openssl-1.0.2n.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/alblxqa7q6qjb1d7a4bqwhc8j3akzyz4-libkrb5-1.15.2.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/fnpcab60r0xdr7xwrpljyzpxvjz1zq6l-libssh2-1.8.0.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/bqbvihsg679f5hpzhxm5nhcvlbadyi2k-nghttp2-1.24.0.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/mw4xi7qa96dl9fh0gi1rkpxa1b6vinx1-curl-7.58.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/wa7z54qsxgmhlfidzcm6ki74lpximlxz-libpipeline-1.5.0.tar.gz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/8bd1m08q4lmi72h9sr5dcgriy62jsjb3-libpipeline-1.5.0.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/8bd1m08q4lmi72h9sr5dcgriy62jsjb3-libpipeline-1.5.0.drv’ failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lcms2: 2.8 -> 2.9
Date: Tue, 27 Feb 2018 11:14:44 +0000
Message-ID: <35756.c368839964@nixpkgs.nixlore.dev>
In-Reply-To: <35756@nixpkgs.nixlore.dev>
References: <35756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35756#issuecomment-368839964
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35756&attempt_id=00b36d9f-bc4f-437f-9280-bae416a761d4)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/s5aizwn66yhyibxfh3d12xpd84z27lwi-openssl-1.0.2n.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/mj5fsdm3nlhq9ylikx26l8pj6n5qf4mn-libjpeg-turbo-1.5.3.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/alblxqa7q6qjb1d7a4bqwhc8j3akzyz4-libkrb5-1.15.2.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/fnpcab60r0xdr7xwrpljyzpxvjz1zq6l-libssh2-1.8.0.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/bqbvihsg679f5hpzhxm5nhcvlbadyi2k-nghttp2-1.24.0.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/mw4xi7qa96dl9fh0gi1rkpxa1b6vinx1-curl-7.58.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/h4hxa4c7w03lmry3zagyy3i61rlczfmw-libtiff-4.0.9.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/sd1sii9gv0l88syihzfckcrgiljj6wxy-lcms2-2.9.tar.gz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/7q3rakcs7r6w66pryqrmr1v4kvy8s04m-lcms2-2.9.drv’: 5 dependencies couldn't be built
error: build of ‘/nix/store/7q3rakcs7r6w66pryqrmr1v4kvy8s04m-lcms2-2.9.drv’ failed
```

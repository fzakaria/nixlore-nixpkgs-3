From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 16:33:10 +0000
Message-ID: <42122.c399691209@nixpkgs.nixlore.dev>
In-Reply-To: <42122@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#issuecomment-399691209
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42122&attempt_id=bfc442b5-78d5-47ac-8090-23dd00ddd4d6)

Attempted: guile-reader, skribilo

Partial log (click to expand)
```
copying path '/nix/store/q60z4jiysk2sykxii90f137vkv83cyzy-texlive-core-big.bin-2017-luatex' from 'https://cache.nixos.org'...
copying path '/nix/store/347yidkxlyd8zzdggswm90rj00jnics3-texlive-core-big.bin-2017-metafont' from 'https://cache.nixos.org'...
copying path '/nix/store/wq9msz0nzd392b332jgx9r1m5v4i2k3b-texlive-core-big.bin-2017-metapost' from 'https://cache.nixos.org'...
copying path '/nix/store/rbdppyb9hix1zpkayx0j3piphkz3n0ls-texlive-core-big.bin-2017-xetex' from 'https://cache.nixos.org'...
copying path '/nix/store/bhrb7bvmq3ww2cdck3j77v6bmxk7va8a-texlive-combined-small-2017' from 'https://cache.nixos.org'...
100  654k  100  654k    0     0   411k      0  0:00:01  0:00:01 --:--:--  699k
cannot build derivation '/nix/store/vr8pvyd6y6bfdj9cyx1ccxm31ihglfz1-guile-reader-0.6.2.drv': 1 dependencies couldn't be built
100 1551k  100 1551k    0     0   577k      0  0:00:02  0:00:02 --:--:--  503k
cannot build derivation '/nix/store/7js409r11j3cm7ys24g7lnz9d41gan6a-skribilo-0.9.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7js409r11j3cm7ys24g7lnz9d41gan6a-skribilo-0.9.4.drv', '/nix/store/vr8pvyd6y6bfdj9cyx1ccxm31ihglfz1-guile-reader-0.6.2.drv' failed
```

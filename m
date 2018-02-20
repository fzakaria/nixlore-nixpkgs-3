From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: fix build with gcc7, incl. libpqxx update
Date: Tue, 20 Feb 2018 20:57:04 +0000
Message-ID: <35125.c367116548@nixpkgs.nixlore.dev>
In-Reply-To: <35125@nixpkgs.nixlore.dev>
References: <35125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35125#issuecomment-367116548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35125&attempt_id=97a66d07-8aa6-4071-9926-ed2250344466)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/lpby0y9rq47dmnlgrza7mwqdnr5wivw5-cryptonite-0.24.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/znl5vi8jfvvhvldjpm49qhksx543xnfs-graphviz-2999.19.0.0.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/i2vxpachhildwqagfn2a1dd1a7z509n4-sandi-0.4.1.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/sxf37zkj5ah736gl69ddmfcxfsmdnwdp-scientific-0.3.5.2.drv’: 13 dependencies couldn't be built
cannot build derivation ‘/nix/store/knxnf090yanryq2h9j6ry4bqk85aifc5-zip-archive-0.3.2.2.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/dsflvx7yy62kx619babssblrya6mh5a3-attoparsec-0.13.2.2.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/czvsk0zjh20nhb31nqwxwm2ymmh371zm-cryptohash-0.11.9.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/1xgdk2bxaaj13nhillimqsrwsja91mpx-darcs-2.12.5.drv’: 29 dependencies couldn't be built
cannot build derivation ‘/nix/store/478hasq84pqlc5n4brc6ypzb3p61czgw-hydra-2017-11-21.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/478hasq84pqlc5n4brc6ypzb3p61czgw-hydra-2017-11-21.drv’ failed
```

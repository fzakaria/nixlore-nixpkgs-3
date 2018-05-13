From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnu-config: Update, allowing hacks to be removed
Date: Sun, 13 May 2018 06:12:40 +0000
Message-ID: <40040.c388604208@nixpkgs.nixlore.dev>
In-Reply-To: <40040@nixpkgs.nixlore.dev>
References: <40040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40040#issuecomment-388604208
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40040&attempt_id=f36e52b3-1ce4-4402-b663-063624290274)

Attempted: binutils, gnu-config

Partial log (click to expand)
```
cannot build derivation '/nix/store/s386k92m2nibg3a00p1rxav8fgf373ah-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pggahlh4wgs54m062xq3800g96gllkkc-openssl-1.0.2o.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/z4lp5ppw97f8g0jk30i3kicl3g649dmh-pkg-config-0.29.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xx69mwg4m5kfy86bwilv9lvx9bc2qnlk-libssh2-1.8.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x7lb60ckgcmdvn3n0x6gxr60y8b2l9x1-nghttp2-1.24.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/cvs22wh5vkn7pnndjhqikl1pxy68rmi0-curl-7.59.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/gx2ljly1d17p1bffa20f5rkcg2s9yqz9-config.guess?id=b75cdc942a6172f63b34faf642b8c797239f6776.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4nk9z7hycwrkx6c9fkkx7qv95qaqpb1x-config.sub?id=b75cdc942a6172f63b34faf642b8c797239f6776.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/snm0q4vs2bymjd2bygn9wxkxq7b2gvk6-gnu-config-2016-12-31.drv': 3 dependencies couldn't be built
error: build of '/nix/store/snm0q4vs2bymjd2bygn9wxkxq7b2gvk6-gnu-config-2016-12-31.drv' failed
```

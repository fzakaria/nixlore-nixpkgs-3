From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] nss, libpng updates
Date: Thu, 15 Nov 2018 01:06:14 +0000
Message-ID: <50374.c438877475@nixpkgs.nixlore.dev>
In-Reply-To: <50374@nixpkgs.nixlore.dev>
References: <50374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50374#issuecomment-438877475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50374&attempt_id=1d5825df-53fd-426d-9d3e-82ad3a90dbb7)

Attempted: libpng, nss, sqlite

Partial log (click to expand)
```
cannot build derivation '/nix/store/264gg0p206pdm25lgkad54bj5h52qk5j-nghttp2-1.34.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/mnhfp91ickv9dm8w023vkhfdyk4s6k64-curl-7.62.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/lwb16pnmn4ghd8v3yf29ps5g8xl78x35-libpng-1.6.35-apng.patch.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wj72jswq68r9bqmc69i1y2xa4shi72fp-libpng-1.6.35.tar.xz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ncz7dshn08hgd5gkmyp50caz4vc364v4-nss-3.40.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/swgg8r60kb2jcyfyhyp1n0qap42w584l-sqlite-autoconf-3250300.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ziwxm3x0x8ib7802skwspsxapfcy84gx-libpng-apng-1.6.35.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dks43p27bcsgpgp8pyayp7d16z73rxwk-sqlite-3.25.3.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/94g7zpdd6xakad4gzcp19w29sj3l4lrc-nss-3.40.drv': 6 dependencies couldn't be built
error: build of '/nix/store/94g7zpdd6xakad4gzcp19w29sj3l4lrc-nss-3.40.drv', '/nix/store/dks43p27bcsgpgp8pyayp7d16z73rxwk-sqlite-3.25.3.drv', '/nix/store/ziwxm3x0x8ib7802skwspsxapfcy84gx-libpng-apng-1.6.35.drv' failed
```

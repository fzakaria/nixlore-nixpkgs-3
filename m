From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 15:24:56 +0000
Message-ID: <42122.c399686323@nixpkgs.nixlore.dev>
In-Reply-To: <42122@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#issuecomment-399686323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42122&attempt_id=18e4b1c8-82b4-443c-9452-6720cf769d7c)

Attempted: guile-reader, skribilo

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/dg2pvfrix309y9a0g7s3c6b73bbr7cfn-rustc-1.26.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/ah31wymnqi4ay1hii5qzjixv3dsgxbxg-cargo-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f2z65102789iiwnj4m491dz836ap3sn0-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/izvnbsbffp20cq9qs2swn8pq74m04nmb-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kagfy9ydk4zxya1qwi5s09vd4xrklabs-skribilo-0.9.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/kagfy9ydk4zxya1qwi5s09vd4xrklabs-skribilo-0.9.4.drv', '/nix/store/vqb2fmwzlg1c4kdkr65mw6fg9xl0hjv4-guile-reader-0.6.2.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Skribilo: New Package(s)
Date: Sat, 23 Jun 2018 17:32:53 +0000
Message-ID: <42122.c399695701@nixpkgs.nixlore.dev>
In-Reply-To: <42122@nixpkgs.nixlore.dev>
References: <42122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42122#issuecomment-399695701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42122&attempt_id=a7f79659-42f5-4518-be90-c58afd35ab30)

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
cannot build derivation '/nix/store/9i9n5bangdv79h06l7p3dqa7n15k89i3-skribilo-0.9.4.drv': 2 dependencies couldn't be built
error: build of '/nix/store/9i9n5bangdv79h06l7p3dqa7n15k89i3-skribilo-0.9.4.drv', '/nix/store/y6d11m2y8qdx6rwybhrshkc6kdc1lqs8-guile-reader-0.6.2.drv' failed
```

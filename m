From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snes9x-gtk: 1.56.1 -> 1.56.2
Date: Sat, 23 Jun 2018 18:33:45 +0000
Message-ID: <42446.c399699498@nixpkgs.nixlore.dev>
In-Reply-To: <42446@nixpkgs.nixlore.dev>
References: <42446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42446#issuecomment-399699498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42446&attempt_id=74ee6a0e-206a-4d05-b7b0-43d9d09057e9)

Attempted: snes9x-gtk

Partial log (click to expand)
```
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
'+fp' is not a recognized feature for this target (ignoring feature)
building of '/nix/store/dg2pvfrix309y9a0g7s3c6b73bbr7cfn-rustc-1.26.2.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/ah31wymnqi4ay1hii5qzjixv3dsgxbxg-cargo-1.26.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/f2z65102789iiwnj4m491dz836ap3sn0-librsvg-2.42.4.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h6f0cb9gaz1kixydgbbac8an6njc3k0l-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xpxackkpl2pz75n24f2y0wv4pfjihnkk-snes9x-gtk-1.56.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/xpxackkpl2pz75n24f2y0wv4pfjihnkk-snes9x-gtk-1.56.2.drv' failed
```

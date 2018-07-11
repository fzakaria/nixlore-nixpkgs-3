From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harfbuzz: 1.8.1 -> 1.8.2
Date: Wed, 11 Jul 2018 17:53:39 +0000
Message-ID: <43342.c404256755@nixpkgs.nixlore.dev>
In-Reply-To: <43342@nixpkgs.nixlore.dev>
References: <43342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43342#issuecomment-404256755
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43342&attempt_id=3dc15aef-af6b-4911-bc61-a4e2237cc2ec)

Attempted: harfbuzz

Partial log (click to expand)
```
cannot build derivation '/nix/store/3bid11zvwm2dhbjh2nb3gcggjnv9l8h0-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/70knk0q8z60c87arj5xna3m522cim7al-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/9mxx2xb10gd9nl0gscpwqcf660734k1w-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jpi6cg1yx34n5d9bi0j2cwhjf53aawch-apple-framework-CoreVideo.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/by14bd44mcnlzs1dqm6mzyvdy2c4a639-apple-framework-Foundation.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/0zxmrwg66zv6vzn7dk8ai6ynkq13zdc9-apple-framework-QuartzCore.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/slsv6a3xpgynsyjp88iddj6kn9i4mb9v-apple-framework-Carbon.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/v4idfv0kyf5dccsvxsnsl3z81cfi126d-cairo-1.15.12.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/f7ip5pzcgl8gviw6k9gg2a8l9gb05np8-harfbuzz-1.8.2.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/f7ip5pzcgl8gviw6k9gg2a8l9gb05np8-harfbuzz-1.8.2.drv' failed
```

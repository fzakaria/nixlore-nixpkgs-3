From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 22.0.2 -> 22.0.3
Date: Tue, 09 Oct 2018 09:20:10 +0000
Message-ID: <47756.c428121924@nixpkgs.nixlore.dev>
In-Reply-To: <47756@nixpkgs.nixlore.dev>
References: <47756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47756#issuecomment-428121924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47756&attempt_id=ccbdaf8d-26af-4a59-a8e9-cf9da0986bb1)

Attempted: obs-studio

Partial log (click to expand)
```
copying path '/nix/store/7fdp5mvrj0g8mvwf8ir4avxmksi1hsrd-qtbase-5.11.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/hmnwhj458gvdhslm6j1qr7xm7im8x4wg-qtsvg-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/v62c6a716dryy3h0g5bb4n3wk58yc8l1-qtbase-5.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/82wi9by7hnwdrs9y672qa1ha0h6h7amd-qtsvg-5.11.1-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/3knj0yxa72087vbvrzzcxh5b3p9pa0bb-qtx11extras-5.11.1' from 'https://cache.nixos.org'...
copying path '/nix/store/d22x7faknbay0fqzf33fq49kpqp3jyax-qtsvg-5.11.1-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/v468lr348fhd1lgqn04khr7m14j8dflr-qtx11extras-5.11.1-dev' from 'https://cache.nixos.org'...
cannot build derivation '/nix/store/23s81pxq4h0vhidrws4l27aqi33szlm7-vlc-3.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wnvw44n3zwvba3mfqzzrzbi3c3p0jyha-obs-studio-22.0.3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/wnvw44n3zwvba3mfqzzrzbi3c3p0jyha-obs-studio-22.0.3.drv' failed
```

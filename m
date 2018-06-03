From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ninja: build manual with docbook
Date: Sun, 03 Jun 2018 22:40:16 +0000
Message-ID: <41433.c394197419@nixpkgs.nixlore.dev>
In-Reply-To: <41433@nixpkgs.nixlore.dev>
References: <41433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41433#issuecomment-394197419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41433&attempt_id=59c5d73d-91bd-4840-9058-46faba13ee08)

Attempted: ninja

Partial log (click to expand)
```
cannot build derivation '/nix/store/jh0z84vc6rh0h92in3482f6dhs50aqam-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sgxc0d2fzy1sghcqxv0viss46fa4360x-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/mfqrjkhkzi6xlak1alz0283171ai78k4-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nz2nn1lml2c5q3wwa2lad58rymsc5zf4-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5gpbrzxy4a0k05yyrv4pnpdcqr9cb2dd-python-2.7.15.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/xrdf5b3cd1cnqi3xbwph2qkvfisx59sw-asciidoc-8.6.9.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/89r88xz617zw2bynxjgh3c9haganp45s-libxml2-2.9.8.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/kmrmn7lxcl96rwp9vr5xl37sa48lk87i-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ygi6pzzh3iw94ij5bmypg0qlpc3b8203-ninja-1.8.2.drv': 8 dependencies couldn't be built
error: build of '/nix/store/ygi6pzzh3iw94ij5bmypg0qlpc3b8203-ninja-1.8.2.drv' failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.46.1 -> 0.47.0
Date: Mon, 09 Jul 2018 22:31:36 +0000
Message-ID: <42994.c403640874@nixpkgs.nixlore.dev>
In-Reply-To: <42994@nixpkgs.nixlore.dev>
References: <42994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42994#issuecomment-403640874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42994&attempt_id=d09525b3-0e91-4844-a724-f5a6945fae40)

Attempted: meson

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/vz9a1pgv3pj7y2fcyhphkgz2s3fg0r10-nghttp2-1.32.0.drv’: 6 dependencies couldn't be built
cannot build derivation ‘/nix/store/4b8l9snx74ym4mrw0d6hqqy5jfx1n01l-readline-6.3p08.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/j9rki2n8ksq3r5sammkmimqm8zbfivng-curl-7.60.0.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/mmkw14md0q58pfhjwzfai24yycfpfs0z-python3-3.6.6.drv’: 12 dependencies couldn't be built
cannot build derivation ‘/nix/store/rhqsdq692047b3rqf94yzqj5230llr37-hook.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/0lm00mdp3r7b5i45cpgvvkv1jlcxf7zv-meson-0.47.0.tar.gz.drv’: 4 dependencies couldn't be built
cannot build derivation ‘/nix/store/in02xg3qljif5qj0wa7qh9p2ayk7q3fc-python3.6-bootstrapped-pip-10.0.1.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/hffipzsgxnww85rvalsch5maxwrmc8a2-python3.6-setuptools-39.2.0.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/x41dkq12pksvpqk65p9hbybdxdpn8gsd-meson-0.47.0.drv’: 11 dependencies couldn't be built
error: build of ‘/nix/store/x41dkq12pksvpqk65p9hbybdxdpn8gsd-meson-0.47.0.drv’ failed
```

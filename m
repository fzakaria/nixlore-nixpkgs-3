From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npth: 1.5 -> 1.6
Date: Wed, 18 Jul 2018 22:18:06 +0000
Message-ID: <43719.c406091929@nixpkgs.nixlore.dev>
In-Reply-To: <43719@nixpkgs.nixlore.dev>
References: <43719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43719#issuecomment-406091929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43719&attempt_id=6c35ffce-2495-4722-9048-fca232153fd2)

Attempted: pkgsMusl.gnupg

Partial log (click to expand)
```
cannot build derivation '/nix/store/92gx864848cswi967ij1rin9ykkpnqbv-texlive-combined-2017.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/yk55gk0p17ngj9vpifsv2a1z7l1harv1-dblatex-0.3.10.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/l5ddxk1h593wmdgyxmdy1as2268hlfyz-vala-0.38.9.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/r0jxi1mlswygyy6amhcqwv17js0fgi9x-gtk-doc-1.28.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/98xzn9cccqqp2avl6nxmp1kczzra127n-libsecret-0.18.5.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/xaj771z5zbhwfhp3jk4f7fn67agswrhp-gdk-pixbuf-2.36.12.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/74xag5anl7wxspyjhg4gdd695hll6irh-gtk+-2.24.32.drv': 18 dependencies couldn't be built
cannot build derivation '/nix/store/rafbi0yfa02v5lgj0wshgzq30rpjk142-pinentry-1.1.0.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/g9nida98nx6z5ac8mi00kf6ycp8jws41-gnupg-2.2.8.drv': 19 dependencies couldn't be built
error: build of '/nix/store/g9nida98nx6z5ac8mi00kf6ycp8jws41-gnupg-2.2.8.drv' failed
```

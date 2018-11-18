From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Add check phase to ninja setup hook
Date: Sun, 18 Nov 2018 02:46:26 +0000
Message-ID: <50527.c439663388@nixpkgs.nixlore.dev>
In-Reply-To: <50527@nixpkgs.nixlore.dev>
References: <50527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50527#issuecomment-439663388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50527&attempt_id=56e64628-61b9-4e7c-bccf-e702a9e3abad)

Attempted: glib, ninja

Partial log (click to expand)
```
cannot build derivation '/nix/store/3z43haz23x1kfprq92qpkac270rq84qs-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/nm4i2ygdarqr5p7s8qaryp41xr6szy03-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qjbzpk5ah45ss79piq19z6b1hj5inkwg-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/bmxfgrckxrhvjyxxfvsddjj2kxvm9v8a-python-2.7.15.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/0bmjh9v19n96cdjgck26nilsqbnmas0i-asciidoc-8.6.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/ms5rjgpa1hlrp7sdp8bi1y9096i0pjwm-glib-2.56.0.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/37mnp68y5xxklji2x2gp0142w057p5jl-libxml2-2.9.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/4c3s5n99szgm3nm79rzwnvy37q5zjx8j-libxslt-1.1.32.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/z7lazzi3gvlmvkygqf4r77jckff5lxhl-ninja-1.8.2.drv': 7 dependencies couldn't be built
error: build of '/nix/store/ms5rjgpa1hlrp7sdp8bi1y9096i0pjwm-glib-2.56.0.drv', '/nix/store/z7lazzi3gvlmvkygqf4r77jckff5lxhl-ninja-1.8.2.drv' failed
```

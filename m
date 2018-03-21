From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Wed, 21 Mar 2018 20:58:30 +0000
Message-ID: <37589.c375093334@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375093334
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=0a6e12a0-abad-4538-a1a8-6a5134d0d8c3)

Attempted: lilypond

Partial log (click to expand)
```
cannot build derivation '/nix/store/2iv6199vjzn8g7js5ra3wjjjd639gy8p-avahi-0.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6rkyj90s4yjqdaj81p0d8gd0v9hs78ni-http-parser-2.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i7wghxpm2i2mxwr0i9lsshs3a54a9zr8-cups-2.2.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/ghcnab327a2p47b53cpbf3b4kg89s4d6-libgit2-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0sc10a4p6755ip9mc36n2074w43plj19-cargo-0.24.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/qcd43wmdycnpbqxhkjdf47l7vlqks30x-ghostscript-9.22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bhx9p0if71dbh8v9y5k9db4bs60p4a51-librsvg-2.42.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/86wzg7sq3z1ii0kqrhi2zli5wh010vi5-imagemagick-6.9.9-34.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/70wnd6afm5pmk6d2k0z3cw2cyd5hv72v-lilypond-2.18.2.drv': 3 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/70wnd6afm5pmk6d2k0z3cw2cyd5hv72v-lilypond-2.18.2.drv' failed
```

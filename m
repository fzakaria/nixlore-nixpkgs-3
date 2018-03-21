From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Wed, 21 Mar 2018 19:41:09 +0000
Message-ID: <37589.c375070947@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375070947
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=b3fe916d-44c2-4e5e-a982-cc7f65402b19)

Attempted: lilypond

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/dwq3j7gy35cg59p6nnw0fcxrxhjnjy8x-avahi-0.7.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/x6x45lvcxxbfpzlblmwz9zajik2di3ax-http-parser-2.8.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/gmvqcdvdbxwiy1i88lzs771j8qlh1jrd-cups-2.2.6.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/7aqbnnqrd5nha0vfyq1qsj4mld9k2h7m-libgit2-0.26.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/icfl7nl09as154dxdh0z3fpnb68z2ikq-cargo-0.24.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/b67hwanwrr99jkgs8r12c2k7n8q4pcyg-ghostscript-9.22.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/wvkarwdlzgh2k4hy3524aabsdhmvp24s-librsvg-2.42.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/072h179g1j03sg7sy57fl1aszwz9812k-imagemagick-6.9.9-34.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/6mhg8finnh8n76l63784qj3qf14cz3ph-lilypond-2.18.2.drv’: 3 dependencies couldn't be built
error: build of ‘/nix/store/6mhg8finnh8n76l63784qj3qf14cz3ph-lilypond-2.18.2.drv’ failed
```

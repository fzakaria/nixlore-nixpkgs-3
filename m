From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texinfo: fix for the new perl
Date: Wed, 05 Sep 2018 01:57:55 +0000
Message-ID: <46075.c418574213@nixpkgs.nixlore.dev>
In-Reply-To: <46075@nixpkgs.nixlore.dev>
References: <46075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46075#issuecomment-418574213
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46075&attempt_id=8c87308e-255c-4f79-a1d2-8f7d22b20697)

Attempted: texinfo

Partial log (click to expand)
```
cannot build derivation '/nix/store/bvnwvp0rgq7dby74pqrhky3fgxz9pg8q-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/nbaa55nqjx3mav74lh40xzp05h4884fx-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1009mrd2k0p3bpr3bbdd9ix04cax75sr-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hbwmg01lhfa2prna7nd3226bkwwc4hy0-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/sx2bl40fwy5rz5bnzjlsb8750imcwdxr-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gckak2f7d45nw79j44y8fmfcx54lnq3s-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hxa2rslywikmaskzn98pih2qjxs47z1l-stdenv-linux.drv': 23 dependencies couldn't be built
cannot build derivation '/nix/store/1sgbij6fx5yknj1lh3mwkwzvciczf1ph-perl-5.28.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/f35dx6q0xr5v15bkc8na7z0zxpdzbb7m-texinfo-6.5.drv': 5 dependencies couldn't be built
error: build of '/nix/store/f35dx6q0xr5v15bkc8na7z0zxpdzbb7m-texinfo-6.5.drv' failed
```

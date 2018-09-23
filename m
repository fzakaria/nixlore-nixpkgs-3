From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] treewide: mass rebuild noop cleanups
Date: Sun, 23 Sep 2018 19:13:53 +0000
Message-ID: <47233.c423840319@nixpkgs.nixlore.dev>
In-Reply-To: <47233@nixpkgs.nixlore.dev>
References: <47233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47233#issuecomment-423840319
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47233&attempt_id=70f3107a-d5f4-4cb2-af1a-571d6247d081)

Attempted: gcc7, libdaemon, linuxHeaders, llvm_5, newt, pkgconfig, stdenv, texinfo

Partial log (click to expand)
```
cannot build derivation '/nix/store/v88iwmvr6smk46mik6ha9h25ngbvw7j3-perl5.28.0-XML-Parser-2.44.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/1dfmm3zl3z5gq0m8nr9zy269cb7c62xj-intltool-0.51.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/w4bf14ylkmk2hjy55b7q5q2j53d12xmv-gnome-doc-utils-0.20.10.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/2gr4bygnvrc1cl0sczfirqbncpf7sp06-shadow-4.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/rwinljk9asx5bp3jl1fli0s1j2ynym2d-util-linux-2.32.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/w1qypjydppjiysf4q3wlg47w9z5rgkf6-e2fsprogs-1.44.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jym3ccvyzmv3g1a718z2737m0fv0il19-libarchive-3.3.2.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/y04x7qy9b5jdr9g7sgp7n53z09mwsnpd-cmake-3.12.1.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/nb1ww7p4am45shj9dybnv9hqzsww00kw-llvm-5.0.2.drv': 8 dependencies couldn't be built
error: build of '/nix/store/5v1agk29ycij47xb704lh6zi3hnzl6qn-texinfo-6.5.drv', '/nix/store/8szqv2qd8pkbqb2df5j081iniv6k1r25-pkg-config-0.29.2.drv', '/nix/store/bg6az8bb1b147mghc4r9i5pvryg53k16-libdaemon-0.14.drv', '/nix/store/bnmwz9ll6c61bc2k0076l5385viwckdd-stdenv-linux.drv', '/nix/store/h32lkx4ga2jak0yfnsm805y1sxh9mw6y-gcc-wrapper-7.3.0.drv', '/nix/store/ipmw91zl98p2ais7gab00p2sjvp66h2i-linux-headers-4.18.3.drv', '/nix/store/nb1ww7p4am45shj9dybnv9hqzsww00kw-llvm-5.0.2.drv', '/nix/store/wixwkk04r9iwbmv7qrjn1zcdi1jsgdj7-newt-0.52.20.drv' failed
```

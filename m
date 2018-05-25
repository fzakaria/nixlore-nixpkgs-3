From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Fri, 25 May 2018 10:05:55 +0000
Message-ID: <41009.c392006252@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-392006252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=adc8917d-2a09-44ed-aa7f-b1b16e885ae7)

Attempted: gimp, yuicompressor

The following builds were skipped because they don't evaluate on x86_64-darwin: atlassian-cli, okteta, renoise, simgrid

Partial log (click to expand)
```
cannot build derivation '/nix/store/nsrk5ynx44f01yhz7rlllfd162nxxb0l-vala-0.40.6.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/8npwlr5g8q1z28rivzngxnccrhd6yfpn-gexiv2-0.10.8.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/khs6l2xiw6yb9grwrdpsay2ikza8498r-gtk-doc-1.28.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/j0580ahlnfaqfl9vyw5f2dlsxf5v8hv6-librsvg-2.42.2.drv': 17 dependencies couldn't be built
cannot build derivation '/nix/store/qh8486avh5pig2fi6624nadc1sapmrsc-gegl-0.4.2.drv': 20 dependencies couldn't be built
cannot build derivation '/nix/store/w2ddh334ff33g0sxhgcd2237l7yzr1n0-gtk-mac-integration-2.0.8.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/1i6ilzjqfk5b4b8phfrw49b7xcc584s3-imagemagick-6.9.9-34.drv': 21 dependencies couldn't be built
cannot build derivation '/nix/store/ahmqva3jpykm8f0d9s5iqi9lh38723wl-libwmf-0.2.8.4.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/gz1h8ipflq8x6bvlcap86f5y3wb0j8df-gimp-2.10.2.drv': 45 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1ciih3283kdy5kk039s8kf6p7ggprrsy-yuicompressor-2.4.8.drv', '/nix/store/gz1h8ipflq8x6bvlcap86f5y3wb0j8df-gimp-2.10.2.drv' failed
```

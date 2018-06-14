From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: can be built on hydra?
Date: Thu, 14 Jun 2018 10:12:18 +0000
Message-ID: <41987.c397244344@nixpkgs.nixlore.dev>
In-Reply-To: <41987@nixpkgs.nixlore.dev>
References: <41987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41987#issuecomment-397244344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41987&attempt_id=bb639a3b-e119-431f-bb8d-5c7a73e2d6e1)

Attempted: nerdfonts

Partial log (click to expand)
```
'/build/source/patched-fonts/FiraMono/Medium/complete/Fura Mono Medium Nerd Font Complete.otf' -> '/nix/store/v0jaklr0v5kbr6ljnswkm49rc4545f2i-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/Fura Mono Medium Nerd Font Complete.otf'
'/build/source/patched-fonts/FiraMono/Medium/complete/Fura Mono Medium Nerd Font Complete Mono.otf' -> '/nix/store/v0jaklr0v5kbr6ljnswkm49rc4545f2i-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/Fura Mono Medium Nerd Font Complete Mono.otf'
'/build/source/patched-fonts/FiraMono/Bold/complete/Fura Mono Bold Nerd Font Complete.otf' -> '/nix/store/v0jaklr0v5kbr6ljnswkm49rc4545f2i-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/Fura Mono Bold Nerd Font Complete.otf'
'/build/source/patched-fonts/FiraMono/Bold/complete/Fura Mono Bold Nerd Font Complete Mono.otf' -> '/nix/store/v0jaklr0v5kbr6ljnswkm49rc4545f2i-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/Fura Mono Bold Nerd Font Complete Mono.otf'
which: no fc-cache in (/nix/store/xbs6a0h09b1zw6ggcsck0lp1spfvdz2g-patchelf-0.9/bin:/nix/store/h8xh5mb8dgl3b14lxz7ig4ygx1i9ri4n-paxctl-0.9/bin:/nix/store/9sh21njz4kmk50jr4gi9sqqprfvh6r9s-gcc-wrapper-7.3.0/bin:/nix/store/8qc19s5ap6n1ddsla975v29kx4s00alb-gcc-7.3.0/bin:/nix/store/sflclv6f3qnbfgcch65ifcxlam1k1akh-glibc-2.27-bin/bin:/nix/store/s8g53fd943rsrnpih79akszwfb2n0r5s-coreutils-8.29/bin:/nix/store/8i2chclkaz1360v59h66lhy8z4h2v7cb-binutils-wrapper-2.30/bin:/nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin:/nix/store/sflclv6f3qnbfgcch65ifcxlam1k1akh-glibc-2.27-bin/bin:/nix/store/s8g53fd943rsrnpih79akszwfb2n0r5s-coreutils-8.29/bin:/nix/store/rzrhi82wpli27jsy6v0cnkccncgnk3r0-which-2.21/bin:/nix/store/s8g53fd943rsrnpih79akszwfb2n0r5s-coreutils-8.29/bin:/nix/store/ik11iw4mmk3mgj6imhgw3j6f7jhhxrhl-findutils-4.6.0/bin:/nix/store/zkk4xxbgsh52hb3plg26ggw0i5fjxwap-diffutils-3.6/bin:/nix/store/16gdyvrb69ch1wmbr8rjv403d1bygkay-gnused-4.5/bin:/nix/store/ps38aqccrfdv0hhshwpv6pa8iva4yrbm-gnugrep-3.1/bin:/nix/store/q1vmav6vjzrnigf3lqgc6b1m3jrc278l-gawk-4.2.1/bin:/nix/store/jkpjc81yhvza4550mxvzz506vqjjkmfs-gnutar-1.30/bin:/nix/store/gahd28hx8qsh4n47hlf9wsfiwkh9b90s-gzip-1.9/bin:/nix/store/888jrflkb8b2zf11y9w1df4fczwx83lz-bzip2-1.0.6.0.1-bin/bin:/nix/store/xz7s9qgha359g0fihy0c2yibvn1qiink-gnumake-4.2.1/bin:/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin:/nix/store/5176zv54g7bd0fbh189w23vxc681wl5s-patch-2.7.6/bin:/nix/store/vk62kgkqy0zvssch2rjbcfyf6gx0hw4s-xz-5.2.4-bin/bin)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v0jaklr0v5kbr6ljnswkm49rc4545f2i-nerdfonts-2.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
checking for references to /build in /nix/store/v0jaklr0v5kbr6ljnswkm49rc4545f2i-nerdfonts-2.0.0...
/nix/store/v0jaklr0v5kbr6ljnswkm49rc4545f2i-nerdfonts-2.0.0
```

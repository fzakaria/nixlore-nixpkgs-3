From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: 1.1.0 -> 2.0.0
Date: Sun, 08 Apr 2018 13:51:15 +0000
Message-ID: <38510.c379552211@nixpkgs.nixlore.dev>
In-Reply-To: <38510@nixpkgs.nixlore.dev>
References: <38510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38510#issuecomment-379552211
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38510&attempt_id=2a6a34f8-301a-441a-9686-69d5f1a27fc2)

Attempted: nerdfonts

Partial log (click to expand)
```
'/build/source/patched-fonts/DejaVuSansMono/Italic/complete/DejaVu Sans Mono Oblique Nerd Font Complete.ttf' -> '/nix/store/qi9kz0x5mwp1570qkzxjpgywnbrnrck2-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/DejaVu Sans Mono Oblique Nerd Font Complete.ttf'
'/build/source/patched-fonts/DejaVuSansMono/Italic/complete/DejaVu Sans Mono Oblique Nerd Font Complete Mono.ttf' -> '/nix/store/qi9kz0x5mwp1570qkzxjpgywnbrnrck2-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/DejaVu Sans Mono Oblique Nerd Font Complete Mono.ttf'
'/build/source/patched-fonts/DejaVuSansMono/Bold-Italic/complete/DejaVu Sans Mono Bold Oblique Nerd Font Complete.ttf' -> '/nix/store/qi9kz0x5mwp1570qkzxjpgywnbrnrck2-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/DejaVu Sans Mono Bold Oblique Nerd Font Complete.ttf'
'/build/source/patched-fonts/DejaVuSansMono/Bold-Italic/complete/DejaVu Sans Mono Bold Oblique Nerd Font Complete Mono.ttf' -> '/nix/store/qi9kz0x5mwp1570qkzxjpgywnbrnrck2-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/DejaVu Sans Mono Bold Oblique Nerd Font Complete Mono.ttf'
which: no fc-cache in (/nix/store/7inxdf88zz2msxmd3m6dhhxdsxkbad5k-patchelf-0.9/bin:/nix/store/n9kdl63krsqix92b9hz5hwfy2322zi3h-paxctl-0.9/bin:/nix/store/4r5kszyy0iirc5agfah45lvz7mnnsrb4-gcc-wrapper-7.3.0/bin:/nix/store/cm5znbhvylrh702hhsy9hnad7wk3v7xv-gcc-7.3.0/bin:/nix/store/jy6igfw7xawlhsyk7f7cjng8hd0dqdpf-glibc-2.26-131-bin/bin:/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin:/nix/store/1is4c0vfcs0q5i3ygij21y6z713lihw9-binutils-wrapper-2.28.1/bin:/nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin:/nix/store/jy6igfw7xawlhsyk7f7cjng8hd0dqdpf-glibc-2.26-131-bin/bin:/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin:/nix/store/dix5whv5hlhjjrvrr2l7w85qkrw7hxxp-which-2.21/bin:/nix/store/qrxs7sabhqcr3j9ai0j0cp58zfnny0jz-coreutils-8.29/bin:/nix/store/3ixa5cn578zz4pr81a0rdkbi4dal748a-findutils-4.6.0/bin:/nix/store/p8x2s5ch40yybrkl57swp4b0rs2bnaki-diffutils-3.6/bin:/nix/store/r0wkp0vkw6wjfl0skmdpykabgj1bkyn2-gnused-4.4/bin:/nix/store/xd4m1v7q7kn902p8hvnfn79c2wjijlif-gnugrep-3.1/bin:/nix/store/hdpv6al52bz14mf8ffnjkp62f8haq3vd-gawk-4.2.1/bin:/nix/store/rng0r3whml1jql1s6ps11v7f8cxmna04-gnutar-1.30/bin:/nix/store/mrwabgy72d3ab6c80d21gmsw5lkixjnz-gzip-1.9/bin:/nix/store/9wj6nikq0h48gmh8dhdr6dyqd54xgzk0-bzip2-1.0.6.0.1-bin/bin:/nix/store/qz5lb9xwxy8rws569ra7v0i1asbk4g1l-gnumake-4.2.1/bin:/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin:/nix/store/h69mmb2cix9lyk4162wa72p0jcmw157x-patch-2.7.6/bin:/nix/store/qh62aip5awsbkgs4yzjwpdgzwpal72fd-xz-5.2.3-bin/bin)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qi9kz0x5mwp1570qkzxjpgywnbrnrck2-nerdfonts-2.0.0
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
checking for references to /build in /nix/store/qi9kz0x5mwp1570qkzxjpgywnbrnrck2-nerdfonts-2.0.0...
/nix/store/qi9kz0x5mwp1570qkzxjpgywnbrnrck2-nerdfonts-2.0.0
```

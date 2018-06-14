From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: can be built on hydra?
Date: Thu, 14 Jun 2018 10:09:35 +0000
Message-ID: <41987.c397243605@nixpkgs.nixlore.dev>
In-Reply-To: <41987@nixpkgs.nixlore.dev>
References: <41987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41987#issuecomment-397243605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41987&attempt_id=35a67d54-215a-45b3-bcd5-614181cdd059)

Attempted: nerdfonts

Partial log (click to expand)
```
'/build/source/patched-fonts/Hasklig/Italic/complete/Hasklug Italic Nerd Font Complete.otf' -> '/nix/store/dy65w7hmp3h7j9h1kyds05j7qaw01c80-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/Hasklug Italic Nerd Font Complete.otf'
'/build/source/patched-fonts/Hasklig/Italic/complete/Hasklug Italic Nerd Font Complete Mono.otf' -> '/nix/store/dy65w7hmp3h7j9h1kyds05j7qaw01c80-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/Hasklug Italic Nerd Font Complete Mono.otf'
'/build/source/patched-fonts/Hasklig/Bold/complete/Hasklug Bold Nerd Font Complete Mono.otf' -> '/nix/store/dy65w7hmp3h7j9h1kyds05j7qaw01c80-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/Hasklug Bold Nerd Font Complete Mono.otf'
'/build/source/patched-fonts/Hasklig/Bold/complete/Hasklug Bold Nerd Font Complete.otf' -> '/nix/store/dy65w7hmp3h7j9h1kyds05j7qaw01c80-nerdfonts-2.0.0/share/fonts/truetype/NerdFonts/Hasklug Bold Nerd Font Complete.otf'
which: no fc-cache in (/nix/store/4rlf2n76k9fphlkqkia61xlqfj62w21h-patchelf-0.9/bin:/nix/store/km4gkvq70cx0axbgpkvr3w80prdf576f-paxctl-0.9/bin:/nix/store/vhg71q6zx8xbb851kyah0flyjjglapq7-gcc-wrapper-7.3.0/bin:/nix/store/jbifj9j7jpycamc950i898msrxxj876k-gcc-7.3.0/bin:/nix/store/rvfaa3fxhnbafn2mvxx5msqaip3afwx5-glibc-2.27-bin/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/yj9p0rmq6phvg5x653zl9f138pm7cnzg-binutils-wrapper-2.30/bin:/nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin:/nix/store/rvfaa3fxhnbafn2mvxx5msqaip3afwx5-glibc-2.27-bin/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/q4daccwzqqb8k5wcx45qrbpsl83vbxpc-which-2.21/bin:/nix/store/x6drb9dk0wj88lspd9jm8vdcihb2bnax-coreutils-8.29/bin:/nix/store/1cy338k5r2xmcbp1x4mg19l1mj0bcx7y-findutils-4.6.0/bin:/nix/store/vmq31b85bvpixxfmc7xf7jl0s1fp7f5g-diffutils-3.6/bin:/nix/store/n5gjyzk0v6n3whwp8fhkfkcbvx47nl2l-gnused-4.5/bin:/nix/store/889crh8aaml1p3fcnq74viqy7sbppz2q-gnugrep-3.1/bin:/nix/store/qh1x4rikr2iqzyrn2adbjr1hyb9a7ihj-gawk-4.2.1/bin:/nix/store/fjh974kzdcab7yp0ibmwwymmgbi6cg59-gnutar-1.30/bin:/nix/store/ix32wkg4z56j44q5rdi5hai0r4biap02-gzip-1.9/bin:/nix/store/7vlw1w44q97v48siv18w74i5bsz47a25-bzip2-1.0.6.0.1-bin/bin:/nix/store/vw1kl3v5fr1x10na990xj25iafz4dbv1-gnumake-4.2.1/bin:/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin:/nix/store/7jlikb5bpak608f04ydg0p1ahwqicp8c-patch-2.7.6/bin:/nix/store/54a2kafnrsrlhlp6jhd93hsvifchdbd0-xz-5.2.4-bin/bin)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dy65w7hmp3h7j9h1kyds05j7qaw01c80-nerdfonts-2.0.0
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
checking for references to /build in /nix/store/dy65w7hmp3h7j9h1kyds05j7qaw01c80-nerdfonts-2.0.0...
/nix/store/dy65w7hmp3h7j9h1kyds05j7qaw01c80-nerdfonts-2.0.0
```

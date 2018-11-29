From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: cross-fixes
Date: Thu, 29 Nov 2018 05:03:17 +0000
Message-ID: <51180.c442707507@nixpkgs.nixlore.dev>
In-Reply-To: <51180@nixpkgs.nixlore.dev>
References: <51180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51180#issuecomment-442707507
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51180&attempt_id=b780939c-c4c1-43d8-9bce-f07935b62eea)

Attempted: cups, luaPackages.luasocket, ssmtp, xorg.libX11, xorg.libXv

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64/man to /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64
shrinking /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64/sbin/ssmtp
gzipping man pages under /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64/share/man/
strip is /nix/store/yldzqb0x7gmycr1z0sa8h640lyr9gl84-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64/libexec  /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64/sbin
patching script interpreter paths in /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64
checking for references to /build/ in /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64...
moving /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64/sbin/* to /nix/store/7ggl1kh9mydsf3wl321cbvjckyyh4qzx-ssmtp-2.64/bin
```

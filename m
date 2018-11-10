From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Remove jdk dependency on aarch32/64
Date: Sat, 10 Nov 2018 18:29:32 +0000
Message-ID: <50179.c437606284@nixpkgs.nixlore.dev>
In-Reply-To: <50179@nixpkgs.nixlore.dev>
References: <50179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50179#issuecomment-437606284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50179&attempt_id=c5049545-c47a-4a82-9ec7-40a45bd35a0b)

Attempted: R

Partial log (click to expand)
```
shrinking /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1/lib/R/modules/internet.so
shrinking /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1/lib/R/lib/libR.so
shrinking /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1/lib/R/bin/exec/R
shrinking /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1/lib/R/bin/Rscript
gzipping man pages under /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1/lib  /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1/bin
patching script interpreter paths in /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1
checking for references to /build in /nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1...
/nix/store/2wawjqmks6qlkarn1w8vn5n1r5zgwswp-R-3.5.1
```

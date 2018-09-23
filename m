From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.libxcb: 1.12 -> 1.13
Date: Sun, 23 Sep 2018 13:21:23 +0000
Message-ID: <47219.c423816097@nixpkgs.nixlore.dev>
In-Reply-To: <47219@nixpkgs.nixlore.dev>
References: <47219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47219#issuecomment-423816097
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47219&attempt_id=34cc5729-4007-4880-8da1-6dc299143c2c)

Attempted: xorg.libxcb

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/6ysmzp8s3z9rsacmnwh0hhkmrnl8534m-libxcb-1.13
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rsnnfa4nc3hk6845f10wdwgaiz4p91ff-libxcb-1.13-dev/lib
patching script interpreter paths in /nix/store/rsnnfa4nc3hk6845f10wdwgaiz4p91ff-libxcb-1.13-dev
gzipping man pages under /nix/store/kbsnpwl13cmjnhy3g2db57ww8s5785mp-libxcb-1.13-man/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kbsnpwl13cmjnhy3g2db57ww8s5785mp-libxcb-1.13-man
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/kss42p9kksjd8qf6cyc8m2fyc3q9aadk-libxcb-1.13-doc
/nix/store/6ysmzp8s3z9rsacmnwh0hhkmrnl8534m-libxcb-1.13
```

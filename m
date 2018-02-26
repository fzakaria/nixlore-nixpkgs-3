From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mp3blaster: Build with support for ogg vorbis
Date: Mon, 26 Feb 2018 21:10:46 +0000
Message-ID: <35683.c368651640@nixpkgs.nixlore.dev>
In-Reply-To: <35683@nixpkgs.nixlore.dev>
References: <35683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35683#issuecomment-368651640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35683&attempt_id=6780fa1b-6d91-4c18-af92-b2501f296979)

Partial log (click to expand)
```
shrinking /nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6/bin/splay
shrinking /nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6/bin/mp3tag
shrinking /nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6/bin/mp3blaster
shrinking /nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6/bin/nmixer
gzipping man pages under /nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6/share/man/
strip is /nix/store/ggjc1mfsicyq31xlg5d51hl9lc21wxnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6/bin
patching script interpreter paths in /nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6
checking for references to /build in /nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6...
/nix/store/wky8yv55hbg7n5rwn78jdjc2862yk57l-mp3blaster-3.2.6
```

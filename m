From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: init at 1.0.8
Date: Fri, 02 Mar 2018 13:55:13 +0000
Message-ID: <35494.c369926768@nixpkgs.nixlore.dev>
In-Reply-To: <35494@nixpkgs.nixlore.dev>
References: <35494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35494#issuecomment-369926768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35494&attempt_id=41ec3d42-be3f-42de-8f48-4c92c4bb2cb0)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/gnujump-1.0.8'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ig9gm445fn718csn0bvf15w3k22ihplb-gnujump-1.0.8
shrinking /nix/store/ig9gm445fn718csn0bvf15w3k22ihplb-gnujump-1.0.8/bin/gnujump
gzipping man pages under /nix/store/ig9gm445fn718csn0bvf15w3k22ihplb-gnujump-1.0.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ig9gm445fn718csn0bvf15w3k22ihplb-gnujump-1.0.8/bin
patching script interpreter paths in /nix/store/ig9gm445fn718csn0bvf15w3k22ihplb-gnujump-1.0.8
checking for references to /build in /nix/store/ig9gm445fn718csn0bvf15w3k22ihplb-gnujump-1.0.8...
/nix/store/ig9gm445fn718csn0bvf15w3k22ihplb-gnujump-1.0.8
```

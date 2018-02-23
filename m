From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 1.0.0 -> 1.0.1
Date: Fri, 23 Feb 2018 13:00:05 +0000
Message-ID: <35385.c368002752@nixpkgs.nixlore.dev>
In-Reply-To: <35385@nixpkgs.nixlore.dev>
References: <35385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35385#issuecomment-368002752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35385&attempt_id=7a5666d1-a052-4bc2-b10c-e59894b7415d)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/native'
cp: -r not specified; omitting directory 'target/release/deps'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p11qwpzs8f1cbs3rc1113ppl0jlsvmpd-oxipng-1.0.1
shrinking /nix/store/p11qwpzs8f1cbs3rc1113ppl0jlsvmpd-oxipng-1.0.1/bin/oxipng
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/p11qwpzs8f1cbs3rc1113ppl0jlsvmpd-oxipng-1.0.1/bin
patching script interpreter paths in /nix/store/p11qwpzs8f1cbs3rc1113ppl0jlsvmpd-oxipng-1.0.1
checking for references to /build in /nix/store/p11qwpzs8f1cbs3rc1113ppl0jlsvmpd-oxipng-1.0.1...
/nix/store/p11qwpzs8f1cbs3rc1113ppl0jlsvmpd-oxipng-1.0.1
```

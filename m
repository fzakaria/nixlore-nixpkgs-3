From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Misc fixes
Date: Wed, 21 Nov 2018 06:39:27 +0000
Message-ID: <50867.c440554668@nixpkgs.nixlore.dev>
In-Reply-To: <50867@nixpkgs.nixlore.dev>
References: <50867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50867#issuecomment-440554668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50867&attempt_id=e55b1e69-078e-4a4e-867a-f66ab68365a1)

Attempted: ao, fontconfig, libtirpc, mdbtools, nspr

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dyx6dfp6xm31ghir54j687fv7zj019av-libfive-2018-07-01/lib  /nix/store/dyx6dfp6xm31ghir54j687fv7zj019av-libfive-2018-07-01/bin
patching script interpreter paths in /nix/store/dyx6dfp6xm31ghir54j687fv7zj019av-libfive-2018-07-01
checking for references to /build in /nix/store/dyx6dfp6xm31ghir54j687fv7zj019av-libfive-2018-07-01...
postPatchMkspecs
/nix/store/dyx6dfp6xm31ghir54j687fv7zj019av-libfive-2018-07-01
/nix/store/jpbz33lcdnhg9k6p94qd3rmwfx9c1l65-fontconfig-2.12.6-bin
/nix/store/hbc2wppdqw172qha4hg1d5gr2f1vgdw8-libtirpc-1.1.4
/nix/store/1zp03jc5n8njrf3lmsbq0bassb6xml5p-mdbtools-0.7.1
/nix/store/aka3fbxprl80lj8babh9hxapp4rqqiwa-nspr-4.20
```

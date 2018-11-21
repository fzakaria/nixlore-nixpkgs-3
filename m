From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [WIP] Misc fixes
Date: Wed, 21 Nov 2018 05:13:25 +0000
Message-ID: <50867.c440533489@nixpkgs.nixlore.dev>
In-Reply-To: <50867@nixpkgs.nixlore.dev>
References: <50867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50867#issuecomment-440533489
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50867&attempt_id=b5d2889c-5976-4690-ade8-8753378c8179)

Attempted: ao, fontconfig, libtirpc, mdbtools, nspr

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0bz5rjhjpvg1cjdsxpwlb6xxkb5blvrf-libfive-2018-07-01/lib  /nix/store/0bz5rjhjpvg1cjdsxpwlb6xxkb5blvrf-libfive-2018-07-01/bin
patching script interpreter paths in /nix/store/0bz5rjhjpvg1cjdsxpwlb6xxkb5blvrf-libfive-2018-07-01
checking for references to /build in /nix/store/0bz5rjhjpvg1cjdsxpwlb6xxkb5blvrf-libfive-2018-07-01...
postPatchMkspecs
/nix/store/0bz5rjhjpvg1cjdsxpwlb6xxkb5blvrf-libfive-2018-07-01
/nix/store/jpbz33lcdnhg9k6p94qd3rmwfx9c1l65-fontconfig-2.12.6-bin
/nix/store/hbc2wppdqw172qha4hg1d5gr2f1vgdw8-libtirpc-1.1.4
/nix/store/1zp03jc5n8njrf3lmsbq0bassb6xml5p-mdbtools-0.7.1
/nix/store/aka3fbxprl80lj8babh9hxapp4rqqiwa-nspr-4.20
```

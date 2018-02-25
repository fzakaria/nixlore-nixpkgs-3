From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.6 -> 1.7
Date: Sun, 25 Feb 2018 17:07:11 +0000
Message-ID: <35555.c368325793@nixpkgs.nixlore.dev>
In-Reply-To: <35555@nixpkgs.nixlore.dev>
References: <35555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35555#issuecomment-368325793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35555&attempt_id=f9895255-84b7-44c1-b10f-5174f04d0698)

Partial log (click to expand)
```
shrinking /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7/libexec/bcftools/ad-bias.so
shrinking /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7/libexec/bcftools/GTsubset.so
shrinking /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7/libexec/bcftools/GTisec.so
shrinking /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7/bin/bcftools
gzipping man pages under /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7/libexec  /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7/bin
patching script interpreter paths in /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7
checking for references to /build in /nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7...
/nix/store/vpia6jqh54cm41lk2lw4rnmn758jpz1b-bcftools-1.7
```

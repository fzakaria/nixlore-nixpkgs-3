From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsf: 1.14.41 -> 1.14.42
Date: Tue, 27 Feb 2018 05:36:54 +0000
Message-ID: <35772.c368753499@nixpkgs.nixlore.dev>
In-Reply-To: <35772@nixpkgs.nixlore.dev>
References: <35772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35772#issuecomment-368753499
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35772&attempt_id=c288c499-0e57-46a6-a152-ead46ce5d9c6)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nrr89bxdvlab8flqvfdsyayh3lwqc2sh-libgsf-1.14.42/lib  /nix/store/nrr89bxdvlab8flqvfdsyayh3lwqc2sh-libgsf-1.14.42/bin
patching script interpreter paths in /nix/store/nrr89bxdvlab8flqvfdsyayh3lwqc2sh-libgsf-1.14.42
checking for references to /build in /nix/store/nrr89bxdvlab8flqvfdsyayh3lwqc2sh-libgsf-1.14.42...
shrinking RPATHs of ELF executables and libraries in /nix/store/axa30s15k1ccjc7y4gkgvg2wni2g6lg3-libgsf-1.14.42-dev
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/axa30s15k1ccjc7y4gkgvg2wni2g6lg3-libgsf-1.14.42-dev/lib
patching script interpreter paths in /nix/store/axa30s15k1ccjc7y4gkgvg2wni2g6lg3-libgsf-1.14.42-dev
checking for references to /build in /nix/store/axa30s15k1ccjc7y4gkgvg2wni2g6lg3-libgsf-1.14.42-dev...
/nix/store/nrr89bxdvlab8flqvfdsyayh3lwqc2sh-libgsf-1.14.42
```

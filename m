From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mozo: 1.20.0 -> 1.20.1
Date: Thu, 28 Jun 2018 01:22:16 +0000
Message-ID: <42691.c400880560@nixpkgs.nixlore.dev>
In-Reply-To: <42691@nixpkgs.nixlore.dev>
References: <42691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42691#issuecomment-400880560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42691&attempt_id=17ef99cf-0cb4-4b1b-bccd-b3c01d184367)

Attempted: mate.mozo

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
wrapping `/nix/store/y8i6ndsv3ay8x1z414icd4b36lsdiyqx-mozo-1.20.1/bin/mozo'...
shrinking RPATHs of ELF executables and libraries in /nix/store/y8i6ndsv3ay8x1z414icd4b36lsdiyqx-mozo-1.20.1
gzipping man pages under /nix/store/y8i6ndsv3ay8x1z414icd4b36lsdiyqx-mozo-1.20.1/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/y8i6ndsv3ay8x1z414icd4b36lsdiyqx-mozo-1.20.1/lib  /nix/store/y8i6ndsv3ay8x1z414icd4b36lsdiyqx-mozo-1.20.1/bin
patching script interpreter paths in /nix/store/y8i6ndsv3ay8x1z414icd4b36lsdiyqx-mozo-1.20.1
checking for references to /build in /nix/store/y8i6ndsv3ay8x1z414icd4b36lsdiyqx-mozo-1.20.1...
/nix/store/y8i6ndsv3ay8x1z414icd4b36lsdiyqx-mozo-1.20.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: g3.4.1 -> g3.5.0
Date: Tue, 07 Aug 2018 06:47:24 +0000
Message-ID: <44590.c410951839@nixpkgs.nixlore.dev>
In-Reply-To: <44590@nixpkgs.nixlore.dev>
References: <44590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44590#issuecomment-410951839
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44590&attempt_id=f7fd0fcb-7fe0-4aeb-a746-2cfc40c21a08)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 627 files (updated 627)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qxjx9hji6d4d2rxsmcljxhs3g2hf51j9-gzdoom-3.5.0
shrinking /nix/store/qxjx9hji6d4d2rxsmcljxhs3g2hf51j9-gzdoom-3.5.0/lib/gzdoom/gzdoom
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxjx9hji6d4d2rxsmcljxhs3g2hf51j9-gzdoom-3.5.0/lib  /nix/store/qxjx9hji6d4d2rxsmcljxhs3g2hf51j9-gzdoom-3.5.0/bin
patching script interpreter paths in /nix/store/qxjx9hji6d4d2rxsmcljxhs3g2hf51j9-gzdoom-3.5.0
checking for references to /build in /nix/store/qxjx9hji6d4d2rxsmcljxhs3g2hf51j9-gzdoom-3.5.0...
```

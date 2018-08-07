From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzdoom: g3.4.1 -> g3.5.0
Date: Tue, 07 Aug 2018 19:24:14 +0000
Message-ID: <44590.c411172535@nixpkgs.nixlore.dev>
In-Reply-To: <44590@nixpkgs.nixlore.dev>
References: <44590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44590#issuecomment-411172535
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44590&attempt_id=2fdf58c0-4b20-4e0c-8fda-bd10040e4b5a)

Attempted: gzdoom

Partial log (click to expand)
```
/build/source/build/gzdoom.pk3 contains 627 files (updated 627)
[100%] Built target gzdoom_pk3
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zl7j0xy11l3wjn2svmbn9cr4gxvvkj85-gzdoom-3.5.0
shrinking /nix/store/zl7j0xy11l3wjn2svmbn9cr4gxvvkj85-gzdoom-3.5.0/lib/gzdoom/gzdoom
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zl7j0xy11l3wjn2svmbn9cr4gxvvkj85-gzdoom-3.5.0/lib  /nix/store/zl7j0xy11l3wjn2svmbn9cr4gxvvkj85-gzdoom-3.5.0/bin
patching script interpreter paths in /nix/store/zl7j0xy11l3wjn2svmbn9cr4gxvvkj85-gzdoom-3.5.0
checking for references to /build in /nix/store/zl7j0xy11l3wjn2svmbn9cr4gxvvkj85-gzdoom-3.5.0...
```

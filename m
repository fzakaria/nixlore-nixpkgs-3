From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libxkbcommon:_0.7.2_=E2=86=92_0.8.0?=
Date: Tue, 13 Feb 2018 18:16:35 +0000
Message-ID: <34429.c365355546@nixpkgs.nixlore.dev>
In-Reply-To: <34429@nixpkgs.nixlore.dev>
References: <34429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34429#issuecomment-365355546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34429&attempt_id=e9bc230c-5251-4151-a62d-43059779093e)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/gn1zac53zn0kzw058603d0mvn17c5az3-libxkbcommon-0.8.0-dev
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gn1zac53zn0kzw058603d0mvn17c5az3-libxkbcommon-0.8.0-dev/lib
patching script interpreter paths in /nix/store/gn1zac53zn0kzw058603d0mvn17c5az3-libxkbcommon-0.8.0-dev
checking for references to /build in /nix/store/gn1zac53zn0kzw058603d0mvn17c5az3-libxkbcommon-0.8.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/58p7g49k5jcsp4czs7n69r24651gbk01-libxkbcommon-0.8.0-doc
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/58p7g49k5jcsp4czs7n69r24651gbk01-libxkbcommon-0.8.0-doc
checking for references to /build in /nix/store/58p7g49k5jcsp4czs7n69r24651gbk01-libxkbcommon-0.8.0-doc...
/nix/store/kzkga88g090zdy3qkncl33iwgylkq0np-libxkbcommon-0.8.0
```

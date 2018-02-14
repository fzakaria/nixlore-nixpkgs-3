From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_libxkbcommon:_0.7.2_=E2=86=92_0.8.0?=
Date: Wed, 14 Feb 2018 13:45:53 +0000
Message-ID: <34429.c365611397@nixpkgs.nixlore.dev>
In-Reply-To: <34429@nixpkgs.nixlore.dev>
References: <34429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34429#issuecomment-365611397
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34429&attempt_id=ba774e13-0a73-4404-ba47-8e9bf6f33404)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jg8df0apgk9fh2rwlfg83fylv1b66x9l-libxkbcommon-0.8.0-dev
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jg8df0apgk9fh2rwlfg83fylv1b66x9l-libxkbcommon-0.8.0-dev/lib
patching script interpreter paths in /nix/store/jg8df0apgk9fh2rwlfg83fylv1b66x9l-libxkbcommon-0.8.0-dev
checking for references to /build in /nix/store/jg8df0apgk9fh2rwlfg83fylv1b66x9l-libxkbcommon-0.8.0-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/wz2dhki03b7j8pbbadfbn1yx2pzwmh6x-libxkbcommon-0.8.0-doc
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/wz2dhki03b7j8pbbadfbn1yx2pzwmh6x-libxkbcommon-0.8.0-doc
checking for references to /build in /nix/store/wz2dhki03b7j8pbbadfbn1yx2pzwmh6x-libxkbcommon-0.8.0-doc...
/nix/store/rrq7f51svyzalh8qrhfy9q7fpkpk98k1-libxkbcommon-0.8.0
```

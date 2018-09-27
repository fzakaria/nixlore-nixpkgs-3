From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks: 2.8.0 -> 2.8.1
Date: Thu, 27 Sep 2018 14:00:42 +0000
Message-ID: <47422.c425103835@nixpkgs.nixlore.dev>
In-Reply-To: <47422@nixpkgs.nixlore.dev>
References: <47422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47422#issuecomment-425103835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47422&attempt_id=aa24dc7a-0195-43a9-bba2-a15b45a7711a)

Attempted: udisks

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lv83b3ad03mpg3f4bgnb3nj5a2pg8zmx-udisks-2.8.1-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lv83b3ad03mpg3f4bgnb3nj5a2pg8zmx-udisks-2.8.1-dev/lib
patching script interpreter paths in /nix/store/lv83b3ad03mpg3f4bgnb3nj5a2pg8zmx-udisks-2.8.1-dev
checking for references to /build in /nix/store/lv83b3ad03mpg3f4bgnb3nj5a2pg8zmx-udisks-2.8.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/r7gy90walh7nm5p1n8had5s4bdddwk97-udisks-2.8.1-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/r7gy90walh7nm5p1n8had5s4bdddwk97-udisks-2.8.1-devdoc
checking for references to /build in /nix/store/r7gy90walh7nm5p1n8had5s4bdddwk97-udisks-2.8.1-devdoc...
/nix/store/sswk4psbiazlr6h2qd44f5r3v9rmm5n1-udisks-2.8.1
```

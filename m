From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python packages: major updates
Date: Mon, 23 Jul 2018 03:34:07 +0000
Message-ID: <43972.c406929786@nixpkgs.nixlore.dev>
In-Reply-To: <43972@nixpkgs.nixlore.dev>
References: <43972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43972#issuecomment-406929786
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43972&attempt_id=88dc49a8-e08a-4253-a05d-2d2f5dea93fc)

Attempted: pipenv, python

Partial log (click to expand)
```
/build/requests-2.19.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2jqyaamav62pp5n783pcz77iqga8a2bj-python3.6-requests-2.19.1
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2jqyaamav62pp5n783pcz77iqga8a2bj-python3.6-requests-2.19.1/lib
patching script interpreter paths in /nix/store/2jqyaamav62pp5n783pcz77iqga8a2bj-python3.6-requests-2.19.1
checking for references to /build in /nix/store/2jqyaamav62pp5n783pcz77iqga8a2bj-python3.6-requests-2.19.1...
strip is /nix/store/a3nk8z2i7m7wa3jdckgv710n7j3yx4b5-binutils-2.30/bin/strip
cannot build derivation '/nix/store/795j8h44s2pwn5zacz1ndfb2lhbq3ikj-pipenv-2018.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/795j8h44s2pwn5zacz1ndfb2lhbq3ikj-pipenv-2018.7.1.drv' failed
```

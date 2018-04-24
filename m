From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libre: 0.5.7 -> 0.5.8
Date: Tue, 24 Apr 2018 19:07:43 +0000
Message-ID: <39419.c384045798@nixpkgs.nixlore.dev>
In-Reply-To: <39419@nixpkgs.nixlore.dev>
References: <39419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39419#issuecomment-384045798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39419&attempt_id=d477b2a0-e3f4-4b31-bb7c-84cddf96f2af)

Attempted: libre

Partial log (click to expand)
```
install -m 0644 libre.pc /nix/store/rqyqr2gb6pxqqah435xznnqwr9zi0xi2-libre-0.5.8/lib/pkgconfig
install -m 0644 mk/re.mk /nix/store/rqyqr2gb6pxqqah435xznnqwr9zi0xi2-libre-0.5.8/share/re
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rqyqr2gb6pxqqah435xznnqwr9zi0xi2-libre-0.5.8
shrinking /nix/store/rqyqr2gb6pxqqah435xznnqwr9zi0xi2-libre-0.5.8/lib/libre.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rqyqr2gb6pxqqah435xznnqwr9zi0xi2-libre-0.5.8/lib
patching script interpreter paths in /nix/store/rqyqr2gb6pxqqah435xznnqwr9zi0xi2-libre-0.5.8
checking for references to /build in /nix/store/rqyqr2gb6pxqqah435xznnqwr9zi0xi2-libre-0.5.8...
/nix/store/rqyqr2gb6pxqqah435xznnqwr9zi0xi2-libre-0.5.8
```

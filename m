From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon: 4.9.1 -> 4.10.0
Date: Sun, 18 Mar 2018 18:41:42 +0000
Message-ID: <37319.c374030931@nixpkgs.nixlore.dev>
In-Reply-To: <37319@nixpkgs.nixlore.dev>
References: <37319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37319#issuecomment-374030931
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37319&attempt_id=9e41c0c0-ae83-4b82-8e1b-b28e10bd8e86)

Attempted: libsForQt5.phonon

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qd45hpajhk23ll69ns8krxsgpj3cszjs-phonon-qt5-4.10.0/lib
patching script interpreter paths in /nix/store/qd45hpajhk23ll69ns8krxsgpj3cszjs-phonon-qt5-4.10.0
checking for references to /build in /nix/store/qd45hpajhk23ll69ns8krxsgpj3cszjs-phonon-qt5-4.10.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/bjklaqi0k5zfrb88rmnhqnqsi3lkr235-phonon-qt5-4.10.0-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bjklaqi0k5zfrb88rmnhqnqsi3lkr235-phonon-qt5-4.10.0-dev/lib
patching script interpreter paths in /nix/store/bjklaqi0k5zfrb88rmnhqnqsi3lkr235-phonon-qt5-4.10.0-dev
checking for references to /build in /nix/store/bjklaqi0k5zfrb88rmnhqnqsi3lkr235-phonon-qt5-4.10.0-dev...
postPatchMkspecs
```

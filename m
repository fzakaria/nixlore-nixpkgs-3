From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpfm: 4.9.0 -> 4.10.0
Date: Thu, 14 Jun 2018 12:20:10 +0000
Message-ID: <42004.c397274145@nixpkgs.nixlore.dev>
In-Reply-To: <42004@nixpkgs.nixlore.dev>
References: <42004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42004#issuecomment-397274145
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42004&attempt_id=bc447591-47aa-49ec-b5f1-44e96fcde2be)

Attempted: libpfm

Partial log (click to expand)
```
make[1]: Leaving directory '/build/libpfm-4.10.0/docs'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9bgf9knc0qjb03a2qz6n2mr30lqwi1c9-libpfm-4.10.0
shrinking /nix/store/9bgf9knc0qjb03a2qz6n2mr30lqwi1c9-libpfm-4.10.0/lib/libpfm.so.4.10.0
gzipping man pages under /nix/store/9bgf9knc0qjb03a2qz6n2mr30lqwi1c9-libpfm-4.10.0/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9bgf9knc0qjb03a2qz6n2mr30lqwi1c9-libpfm-4.10.0/lib
patching script interpreter paths in /nix/store/9bgf9knc0qjb03a2qz6n2mr30lqwi1c9-libpfm-4.10.0
checking for references to /build in /nix/store/9bgf9knc0qjb03a2qz6n2mr30lqwi1c9-libpfm-4.10.0...
/nix/store/9bgf9knc0qjb03a2qz6n2mr30lqwi1c9-libpfm-4.10.0
```

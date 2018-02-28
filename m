From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket_wrapper: 1.1.5 -> 1.1.9
Date: Wed, 28 Feb 2018 17:32:45 +0000
Message-ID: <36027.c369317516@nixpkgs.nixlore.dev>
In-Reply-To: <36027@nixpkgs.nixlore.dev>
References: <36027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36027#issuecomment-369317516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36027&attempt_id=90518af6-865a-4b4d-9b4a-8099292f1f04)

Partial log (click to expand)
```
-- Installing: /nix/store/bq1rg6vnsd9ly9v2nhbh6chimf7nhzg0-socket_wrapper-1.1.9/share/man/man1/socket_wrapper.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/bq1rg6vnsd9ly9v2nhbh6chimf7nhzg0-socket_wrapper-1.1.9
shrinking /nix/store/bq1rg6vnsd9ly9v2nhbh6chimf7nhzg0-socket_wrapper-1.1.9/lib/libsocket_wrapper.so.0.1.9
gzipping man pages under /nix/store/bq1rg6vnsd9ly9v2nhbh6chimf7nhzg0-socket_wrapper-1.1.9/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bq1rg6vnsd9ly9v2nhbh6chimf7nhzg0-socket_wrapper-1.1.9/lib
patching script interpreter paths in /nix/store/bq1rg6vnsd9ly9v2nhbh6chimf7nhzg0-socket_wrapper-1.1.9
checking for references to /build in /nix/store/bq1rg6vnsd9ly9v2nhbh6chimf7nhzg0-socket_wrapper-1.1.9...
/nix/store/bq1rg6vnsd9ly9v2nhbh6chimf7nhzg0-socket_wrapper-1.1.9
```

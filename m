From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdparanoia: Fix private keyword in header
Date: Mon, 23 Apr 2018 16:41:34 +0000
Message-ID: <36979.c383642093@nixpkgs.nixlore.dev>
In-Reply-To: <36979@nixpkgs.nixlore.dev>
References: <36979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36979#issuecomment-383642093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36979&attempt_id=f746b611-40f4-41ce-84b3-f9f0b06ec8e7)

Attempted: cdparanoia

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2
shrinking /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2/bin/cdparanoia
shrinking /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2/lib/libcdda_paranoia.so.0.10.2
shrinking /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2/lib/libcdda_interface.so.0.10.2
gzipping man pages under /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2/lib  /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2/bin
patching script interpreter paths in /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2
checking for references to /build in /nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2...
/nix/store/04k7zfdm7lvsg457sihd2ym0wmbm0v0d-cdparanoia-III-10.2
```

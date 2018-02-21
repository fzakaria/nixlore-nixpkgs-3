From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: 11.1 -> 11.2
Date: Wed, 21 Feb 2018 13:55:48 +0000
Message-ID: <35272.c367333093@nixpkgs.nixlore.dev>
In-Reply-To: <35272@nixpkgs.nixlore.dev>
References: <35272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35272#issuecomment-367333093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35272&attempt_id=d2c42da1-3f6c-4253-9e5e-4ebc795c3ee3)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/snapraid'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nj3qp9jannjqx7bj1yf2vpdq5p54byj9-snapraid-11.2
shrinking /nix/store/nj3qp9jannjqx7bj1yf2vpdq5p54byj9-snapraid-11.2/bin/snapraid
gzipping man pages under /nix/store/nj3qp9jannjqx7bj1yf2vpdq5p54byj9-snapraid-11.2/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nj3qp9jannjqx7bj1yf2vpdq5p54byj9-snapraid-11.2/bin
patching script interpreter paths in /nix/store/nj3qp9jannjqx7bj1yf2vpdq5p54byj9-snapraid-11.2
checking for references to /build in /nix/store/nj3qp9jannjqx7bj1yf2vpdq5p54byj9-snapraid-11.2...
/nix/store/nj3qp9jannjqx7bj1yf2vpdq5p54byj9-snapraid-11.2
```

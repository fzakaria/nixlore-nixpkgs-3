From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsndfile: Add patch for CVE-2018-13139
Date: Sat, 22 Sep 2018 17:30:22 +0000
Message-ID: <47160.c423760278@nixpkgs.nixlore.dev>
In-Reply-To: <47160@nixpkgs.nixlore.dev>
References: <47160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47160#issuecomment-423760278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47160&attempt_id=de7710cb-b71c-4ffa-a89d-1210139a7bae)

Attempted: libsndfile

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/nknsmpc96w4xjyplia5gssicfw5c9rn3-libsndfile-1.0.28-man
gzipping man pages under /nix/store/nknsmpc96w4xjyplia5gssicfw5c9rn3-libsndfile-1.0.28-man/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/nknsmpc96w4xjyplia5gssicfw5c9rn3-libsndfile-1.0.28-man
checking for references to /build in /nix/store/nknsmpc96w4xjyplia5gssicfw5c9rn3-libsndfile-1.0.28-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/2xh5jn80yzyhgrc3rxlxr0kdra9pg7zi-libsndfile-1.0.28-doc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/2xh5jn80yzyhgrc3rxlxr0kdra9pg7zi-libsndfile-1.0.28-doc
checking for references to /build in /nix/store/2xh5jn80yzyhgrc3rxlxr0kdra9pg7zi-libsndfile-1.0.28-doc...
/nix/store/nqn36mgadwvjimhbp6gcg2wvcy7mriwm-libsndfile-1.0.28-bin
```

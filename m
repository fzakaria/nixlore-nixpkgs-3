From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cryptominisat: 5.0.1 -> 5.6.3, enable "full", run tests
Date: Mon, 16 Jul 2018 02:12:05 +0000
Message-ID: <43594.c405136036@nixpkgs.nixlore.dev>
In-Reply-To: <43594@nixpkgs.nixlore.dev>
References: <43594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43594#issuecomment-405136036
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43594&attempt_id=d93a62ba-793d-456d-b998-3cb1575b2bfb)

Attempted: cryptominisat

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3
shrinking /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3/lib/libcryptominisat5.so.5.6
shrinking /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3/lib/python2.7/site-packages/pycryptosat.so
shrinking /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3/bin/cryptominisat5
shrinking /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3/bin/cryptominisat5_simple
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3/lib  /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3/bin
patching script interpreter paths in /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3
checking for references to /build in /nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3...
/nix/store/wg91q6fk35rxspchx10jb53j58k672ax-cryptominisat-5.6.3
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune: 2017-04-12 -> 2018-02-15
Date: Sat, 17 Feb 2018 21:45:40 +0000
Message-ID: <35085.c366473801@nixpkgs.nixlore.dev>
In-Reply-To: <35085@nixpkgs.nixlore.dev>
References: <35085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35085#issuecomment-366473801
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35085&attempt_id=bc00408d-d019-4572-b1db-c01eb213fb98)

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/d7y1r8f6pk71z0yf4np09h5h3kmki3r7-kakoune-unstable-2018-02-15/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d7y1r8f6pk71z0yf4np09h5h3kmki3r7-kakoune-unstable-2018-02-15
shrinking /nix/store/d7y1r8f6pk71z0yf4np09h5h3kmki3r7-kakoune-unstable-2018-02-15/bin/kak
gzipping man pages under /nix/store/d7y1r8f6pk71z0yf4np09h5h3kmki3r7-kakoune-unstable-2018-02-15/share/man/
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7y1r8f6pk71z0yf4np09h5h3kmki3r7-kakoune-unstable-2018-02-15/bin
patching script interpreter paths in /nix/store/d7y1r8f6pk71z0yf4np09h5h3kmki3r7-kakoune-unstable-2018-02-15
checking for references to /build in /nix/store/d7y1r8f6pk71z0yf4np09h5h3kmki3r7-kakoune-unstable-2018-02-15...
/nix/store/d7y1r8f6pk71z0yf4np09h5h3kmki3r7-kakoune-unstable-2018-02-15
```

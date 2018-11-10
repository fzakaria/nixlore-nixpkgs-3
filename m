From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duplicity: 0.7.18.1 -> 0.7.18.2
Date: Sat, 10 Nov 2018 07:37:49 +0000
Message-ID: <50138.c437565295@nixpkgs.nixlore.dev>
In-Reply-To: <50138@nixpkgs.nixlore.dev>
References: <50138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50138#issuecomment-437565295
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50138&attempt_id=fbe11e27-bfb9-4770-bbb5-1d6bd390aac2)

Attempted: duplicity

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2
shrinking /nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2/lib/python2.7/site-packages/duplicity/_librsync.so
gzipping man pages under /nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2/lib  /nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2/bin
patching script interpreter paths in /nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2
checking for references to /build in /nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2...
wrapping `/nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2/bin/.rdiffdir-wrapped'...
wrapping `/nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2/bin/..duplicity-wrapped-wrapped'...
/nix/store/6dla0f8cn3vynar2jzsn33nrf0fdv1fs-duplicity-0.7.18.2
```

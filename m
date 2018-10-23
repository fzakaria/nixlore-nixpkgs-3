From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rng-tools: 5 -> 6.6, jitterentropy: init at 2.1.2
Date: Tue, 23 Oct 2018 21:49:34 +0000
Message-ID: <48843.c432433684@nixpkgs.nixlore.dev>
In-Reply-To: <48843@nixpkgs.nixlore.dev>
References: <48843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48843#issuecomment-432433684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48843&attempt_id=e860e90d-fbc6-4852-8b86-8d2b8735ed18)

Attempted: jitterentropy

The following builds were skipped because they don't evaluate on aarch64-linux: rng-tools

Partial log (click to expand)
```
ln -s libjitterentropy.so.2 /nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2/lib/libjitterentropy.so
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2
shrinking /nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2/lib/libjitterentropy.so.2.1.2
gzipping man pages under /nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2/lib
patching script interpreter paths in /nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2
checking for references to /build in /nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2...
/nix/store/2g7f60q3jymddsxb37ccnvj0zkwzskfk-jitterentropy-2.1.2
```

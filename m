From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mxt-app: 1.27 -> 1.28
Date: Wed, 04 Jul 2018 04:28:59 +0000
Message-ID: <42974.c402359712@nixpkgs.nixlore.dev>
In-Reply-To: <42974@nixpkgs.nixlore.dev>
References: <42974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42974#issuecomment-402359712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42974&attempt_id=c6dbca2d-7990-467d-9349-e71997fce1d0)

Attempted: mxt-app

Partial log (click to expand)
```
  /nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash ./libtool   --mode=install /nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/install -c mxt-app '/nix/store/za9lml4kq2fjc1w8i9zz3wnmjm9cv933-mxt-app-1.28/bin'
libtool: install: /nix/store/kzkid23xcd26f19yh2kxi7v19m3ra315-coreutils-8.29/bin/install -c mxt-app /nix/store/za9lml4kq2fjc1w8i9zz3wnmjm9cv933-mxt-app-1.28/bin/mxt-app
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/za9lml4kq2fjc1w8i9zz3wnmjm9cv933-mxt-app-1.28
shrinking /nix/store/za9lml4kq2fjc1w8i9zz3wnmjm9cv933-mxt-app-1.28/bin/mxt-app
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/za9lml4kq2fjc1w8i9zz3wnmjm9cv933-mxt-app-1.28/bin
patching script interpreter paths in /nix/store/za9lml4kq2fjc1w8i9zz3wnmjm9cv933-mxt-app-1.28
checking for references to /build in /nix/store/za9lml4kq2fjc1w8i9zz3wnmjm9cv933-mxt-app-1.28...
/nix/store/za9lml4kq2fjc1w8i9zz3wnmjm9cv933-mxt-app-1.28
```

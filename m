From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stern: Include bash & zsh completion support
Date: Mon, 26 Nov 2018 19:05:31 +0000
Message-ID: <49668.c441758191@nixpkgs.nixlore.dev>
In-Reply-To: <49668@nixpkgs.nixlore.dev>
References: <49668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49668#issuecomment-441758191
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49668&attempt_id=c9118d54-3e20-4716-b135-6bf34f45287a)

Attempted: stern

Partial log (click to expand)
```
github.com/wercker/stern
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5x2is76b1k9wlq1wcninl48xz0zqn3kg-stern-1.10.0-bin
shrinking /nix/store/5x2is76b1k9wlq1wcninl48xz0zqn3kg-stern-1.10.0-bin/bin/stern
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5x2is76b1k9wlq1wcninl48xz0zqn3kg-stern-1.10.0-bin/bin
patching script interpreter paths in /nix/store/5x2is76b1k9wlq1wcninl48xz0zqn3kg-stern-1.10.0-bin
checking for references to /build in /nix/store/5x2is76b1k9wlq1wcninl48xz0zqn3kg-stern-1.10.0-bin...
strip is /nix/store/n4hb93w6j076xcjw5pm09rdmc09s075b-binutils-2.30/bin/strip
```

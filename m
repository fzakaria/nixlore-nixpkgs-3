From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kakoune: Prefix version with 'v'
Date: Tue, 20 Nov 2018 22:12:06 +0000
Message-ID: <50617.c440447851@nixpkgs.nixlore.dev>
In-Reply-To: <50617@nixpkgs.nixlore.dev>
References: <50617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50617#issuecomment-440447851
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50617&attempt_id=e7a0ddd4-8b55-45c5-a0d7-d354ecd693cb)

Attempted: kakoune

Partial log (click to expand)
```
install -m 0644 ../doc/kak.1.gz /nix/store/rm0764hpb2md5zcmwdv2jh8i2ngnw38v-kakoune-unstable-2018.10.27/share/man/man1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rm0764hpb2md5zcmwdv2jh8i2ngnw38v-kakoune-unstable-2018.10.27
shrinking /nix/store/rm0764hpb2md5zcmwdv2jh8i2ngnw38v-kakoune-unstable-2018.10.27/bin/kak
gzipping man pages under /nix/store/rm0764hpb2md5zcmwdv2jh8i2ngnw38v-kakoune-unstable-2018.10.27/share/man/
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rm0764hpb2md5zcmwdv2jh8i2ngnw38v-kakoune-unstable-2018.10.27/bin
patching script interpreter paths in /nix/store/rm0764hpb2md5zcmwdv2jh8i2ngnw38v-kakoune-unstable-2018.10.27
checking for references to /build in /nix/store/rm0764hpb2md5zcmwdv2jh8i2ngnw38v-kakoune-unstable-2018.10.27...
/nix/store/rm0764hpb2md5zcmwdv2jh8i2ngnw38v-kakoune-unstable-2018.10.27
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.stgit: fix fetcher and meta
Date: Wed, 03 Oct 2018 12:23:55 +0000
Message-ID: <47744.c426617853@nixpkgs.nixlore.dev>
In-Reply-To: <47744@nixpkgs.nixlore.dev>
References: <47744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47744#issuecomment-426617853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47744&attempt_id=ac8b80f6-e490-4b61-bb57-95e6d7cc6e4e)

Attempted: gitAndTools.stgit

Partial log (click to expand)
```
creating /nix/store/0jycn0hmip9l9qqkm2xr6rxi72pp1bys-stgit-0.18/share/stgit/completion
copying stgit-completion.bash -> /nix/store/0jycn0hmip9l9qqkm2xr6rxi72pp1bys-stgit-0.18/share/stgit/completion
running install_egg_info
Writing /nix/store/0jycn0hmip9l9qqkm2xr6rxi72pp1bys-stgit-0.18/lib/python2.7/site-packages/stgit-unknown_version-py2.7.egg-info
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0jycn0hmip9l9qqkm2xr6rxi72pp1bys-stgit-0.18
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0jycn0hmip9l9qqkm2xr6rxi72pp1bys-stgit-0.18/lib  /nix/store/0jycn0hmip9l9qqkm2xr6rxi72pp1bys-stgit-0.18/bin
patching script interpreter paths in /nix/store/0jycn0hmip9l9qqkm2xr6rxi72pp1bys-stgit-0.18
checking for references to /build in /nix/store/0jycn0hmip9l9qqkm2xr6rxi72pp1bys-stgit-0.18...
```

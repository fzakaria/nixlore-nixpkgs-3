From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin-movie-reborn: init at 3.2.10
Date: Thu, 18 Oct 2018 01:22:10 +0000
Message-ID: <48651.c430842988@nixpkgs.nixlore.dev>
In-Reply-To: <48651@nixpkgs.nixlore.dev>
References: <48651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48651#issuecomment-430842988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48651&attempt_id=a139e34f-c3a8-4bb2-a55e-7cba279fa668)

Attempted: deepin.deepin-movie-reborn

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6dsqvxm9szzbw0c20dd2mw6ihi8nf020-deepin-movie-reborn-3.2.10
shrinking /nix/store/6dsqvxm9szzbw0c20dd2mw6ihi8nf020-deepin-movie-reborn-3.2.10/lib/libdmr.so.0.1.0
shrinking /nix/store/6dsqvxm9szzbw0c20dd2mw6ihi8nf020-deepin-movie-reborn-3.2.10/bin/deepin-movie
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6dsqvxm9szzbw0c20dd2mw6ihi8nf020-deepin-movie-reborn-3.2.10/lib  /nix/store/6dsqvxm9szzbw0c20dd2mw6ihi8nf020-deepin-movie-reborn-3.2.10/bin
patching script interpreter paths in /nix/store/6dsqvxm9szzbw0c20dd2mw6ihi8nf020-deepin-movie-reborn-3.2.10
checking for references to /build in /nix/store/6dsqvxm9szzbw0c20dd2mw6ihi8nf020-deepin-movie-reborn-3.2.10...
postPatchMkspecs
postPatchMkspecs
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compsize: init at 2018-04-07
Date: Sat, 12 May 2018 22:03:43 +0000
Message-ID: <40217.c388586455@nixpkgs.nixlore.dev>
In-Reply-To: <40217@nixpkgs.nixlore.dev>
References: <40217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40217#issuecomment-388586455
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40217&attempt_id=1b2ba95f-59b6-441a-9015-cfa66dc43207)

Attempted: compsize

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9038pr2kiawp09ij8z6f8gpq1zhw6w4z-compsize-2018-04-07
shrinking /nix/store/9038pr2kiawp09ij8z6f8gpq1zhw6w4z-compsize-2018-04-07/bin/compsize
gzipping man pages under /nix/store/9038pr2kiawp09ij8z6f8gpq1zhw6w4z-compsize-2018-04-07/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9038pr2kiawp09ij8z6f8gpq1zhw6w4z-compsize-2018-04-07/bin
patching script interpreter paths in /nix/store/9038pr2kiawp09ij8z6f8gpq1zhw6w4z-compsize-2018-04-07
checking for references to /build in /nix/store/9038pr2kiawp09ij8z6f8gpq1zhw6w4z-compsize-2018-04-07...
/nix/store/9038pr2kiawp09ij8z6f8gpq1zhw6w4z-compsize-2018-04-07
```

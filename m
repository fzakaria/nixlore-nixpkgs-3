From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caprice32: unstable-2018-02-10 -> unstable-2018-03-05
Date: Sat, 04 Aug 2018 19:18:08 +0000
Message-ID: <44462.c410471673@nixpkgs.nixlore.dev>
In-Reply-To: <44462@nixpkgs.nixlore.dev>
References: <44462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44462#issuecomment-410471673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44462&attempt_id=12813ec8-aefa-4ba0-9dc0-99d4d5866aad)

Attempted: caprice32

Partial log (click to expand)
```
cp -r resources rom /nix/store/5y2nr0gjyqf5rav1xwl5hdkzmmw0l64k-caprice32-unstable-2018-03-05//share/caprice32
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5y2nr0gjyqf5rav1xwl5hdkzmmw0l64k-caprice32-unstable-2018-03-05
shrinking /nix/store/5y2nr0gjyqf5rav1xwl5hdkzmmw0l64k-caprice32-unstable-2018-03-05/bin/cap32
gzipping man pages under /nix/store/5y2nr0gjyqf5rav1xwl5hdkzmmw0l64k-caprice32-unstable-2018-03-05/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5y2nr0gjyqf5rav1xwl5hdkzmmw0l64k-caprice32-unstable-2018-03-05/bin
patching script interpreter paths in /nix/store/5y2nr0gjyqf5rav1xwl5hdkzmmw0l64k-caprice32-unstable-2018-03-05
checking for references to /build in /nix/store/5y2nr0gjyqf5rav1xwl5hdkzmmw0l64k-caprice32-unstable-2018-03-05...
/nix/store/5y2nr0gjyqf5rav1xwl5hdkzmmw0l64k-caprice32-unstable-2018-03-05
```

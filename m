From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: build with PCRE support
Date: Wed, 21 Nov 2018 22:41:54 +0000
Message-ID: <50896.c440834573@nixpkgs.nixlore.dev>
In-Reply-To: <50896@nixpkgs.nixlore.dev>
References: <50896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50896#issuecomment-440834573
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50896&attempt_id=b4004923-9bb4-416d-8d73-089f0ad07e5d)

Attempted: uwsgi

Partial log (click to expand)
```
total build time: 4 seconds
*** uWSGI is ready, launch it with ./uwsgi ***
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v516j65c359788h3n121iskcfs91rffn-uwsgi-2.0.17.1
shrinking /nix/store/v516j65c359788h3n121iskcfs91rffn-uwsgi-2.0.17.1/bin/uwsgi
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v516j65c359788h3n121iskcfs91rffn-uwsgi-2.0.17.1/lib  /nix/store/v516j65c359788h3n121iskcfs91rffn-uwsgi-2.0.17.1/bin
patching script interpreter paths in /nix/store/v516j65c359788h3n121iskcfs91rffn-uwsgi-2.0.17.1
checking for references to /build in /nix/store/v516j65c359788h3n121iskcfs91rffn-uwsgi-2.0.17.1...
```

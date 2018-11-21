From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uwsgi: build with PCRE support
Date: Wed, 21 Nov 2018 22:41:48 +0000
Message-ID: <50896.c440834546@nixpkgs.nixlore.dev>
In-Reply-To: <50896@nixpkgs.nixlore.dev>
References: <50896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50896#issuecomment-440834546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50896&attempt_id=9a221b56-06ea-4c6d-b94c-a115b05d018b)

Attempted: uwsgi

Partial log (click to expand)
```
total build time: 6 seconds
*** uWSGI is ready, launch it with ./uwsgi ***
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zvf5hxqhzyd74bxr5ckknmxlkpsh2yzy-uwsgi-2.0.17.1
shrinking /nix/store/zvf5hxqhzyd74bxr5ckknmxlkpsh2yzy-uwsgi-2.0.17.1/bin/uwsgi
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zvf5hxqhzyd74bxr5ckknmxlkpsh2yzy-uwsgi-2.0.17.1/lib  /nix/store/zvf5hxqhzyd74bxr5ckknmxlkpsh2yzy-uwsgi-2.0.17.1/bin
patching script interpreter paths in /nix/store/zvf5hxqhzyd74bxr5ckknmxlkpsh2yzy-uwsgi-2.0.17.1
checking for references to /build in /nix/store/zvf5hxqhzyd74bxr5ckknmxlkpsh2yzy-uwsgi-2.0.17.1...
```

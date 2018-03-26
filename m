From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepassxc: fix darwin build
Date: Mon, 26 Mar 2018 08:54:33 +0000
Message-ID: <37790.c376093800@nixpkgs.nixlore.dev>
In-Reply-To: <37790@nixpkgs.nixlore.dev>
References: <37790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37790#issuecomment-376093800
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37790&attempt_id=60960302-f47c-4f85-b442-84b20ba07857)

Attempted: keepassxc

Partial log (click to expand)
```
shrinking /nix/store/rbh2vff1kbi6ny1dvkv25vnbd801gysy-keepassxc-2.3.1/bin/keepassxc-cli
shrinking /nix/store/rbh2vff1kbi6ny1dvkv25vnbd801gysy-keepassxc-2.3.1/bin/keepassxc
shrinking /nix/store/rbh2vff1kbi6ny1dvkv25vnbd801gysy-keepassxc-2.3.1/lib/keepassxc/libkeepassx-autotype-xcb.so
gzipping man pages under /nix/store/rbh2vff1kbi6ny1dvkv25vnbd801gysy-keepassxc-2.3.1/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rbh2vff1kbi6ny1dvkv25vnbd801gysy-keepassxc-2.3.1/lib  /nix/store/rbh2vff1kbi6ny1dvkv25vnbd801gysy-keepassxc-2.3.1/bin
patching script interpreter paths in /nix/store/rbh2vff1kbi6ny1dvkv25vnbd801gysy-keepassxc-2.3.1
checking for references to /tmp/nix-build-keepassxc-2.3.1.drv-0 in /nix/store/rbh2vff1kbi6ny1dvkv25vnbd801gysy-keepassxc-2.3.1...
postPatchMkspecs
postPatchMkspecs
```

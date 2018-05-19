From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5.1: fix broken source fetch
Date: Sat, 19 May 2018 15:25:35 +0000
Message-ID: <40748.c390412269@nixpkgs.nixlore.dev>
In-Reply-To: <40748@nixpkgs.nixlore.dev>
References: <40748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40748#issuecomment-390412269
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40748&attempt_id=f77c1194-9a06-40a1-8931-3c14afc91b2f)

Attempted: lua5_1

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5
shrinking /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5/lib/liblua.so.5.1.5
shrinking /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5/bin/luac
shrinking /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5/bin/lua
gzipping man pages under /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5/lib  /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5/bin
patching script interpreter paths in /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5
checking for references to /build in /nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5...
/nix/store/imlzs9rhjrcdh3m623yxnq8h28yvizzj-lua-5.1.5
```

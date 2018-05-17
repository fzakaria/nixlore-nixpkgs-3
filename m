From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openresty: 1.13.6.1 -> 1.13.6.2
Date: Thu, 17 May 2018 09:55:21 +0000
Message-ID: <40648.c389812340@nixpkgs.nixlore.dev>
In-Reply-To: <40648@nixpkgs.nixlore.dev>
References: <40648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40648#issuecomment-389812340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40648&attempt_id=929a12df-bdde-40f7-ae8b-2e86290351cd)

Attempted: openresty

Partial log (click to expand)
```
shrinking /nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2/lualib/rds/parser.so
shrinking /nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2/lualib/redis/parser.so
shrinking /nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2/lualib/cjson.so
shrinking /nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2/luajit/lib/libluajit-5.1.so.2.1.0
shrinking /nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2/luajit/bin/luajit-2.1.0-beta3
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2/bin
patching script interpreter paths in /nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2
checking for references to /build in /nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2...
/nix/store/2xh4spvv32xiwvashbpk9jx940vycw7g-openresty-1.13.6.2
```

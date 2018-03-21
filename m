From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luacheck: 0.20.0 -> 0.21.2
Date: Wed, 21 Mar 2018 01:26:22 +0000
Message-ID: <37502.c374810790@nixpkgs.nixlore.dev>
In-Reply-To: <37502@nixpkgs.nixlore.dev>
References: <37502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37502#issuecomment-374810790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37502&attempt_id=5b8cd23e-d808-4b25-a04a-03e6187cb8eb)

Attempted: lua52Packages.luacheck

Partial log (click to expand)
```
Please ensure that /nix/store/yywjm0miiknh8plmsvjzwczj0a4i7kwa-lua5.2-luacheck-0.21.2/bin is in PATH.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yywjm0miiknh8plmsvjzwczj0a4i7kwa-lua5.2-luacheck-0.21.2
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yywjm0miiknh8plmsvjzwczj0a4i7kwa-lua5.2-luacheck-0.21.2/bin
patching script interpreter paths in /nix/store/yywjm0miiknh8plmsvjzwczj0a4i7kwa-lua5.2-luacheck-0.21.2
/nix/store/yywjm0miiknh8plmsvjzwczj0a4i7kwa-lua5.2-luacheck-0.21.2/bin/luacheck: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/yywjm0miiknh8plmsvjzwczj0a4i7kwa-lua5.2-luacheck-0.21.2/bin/luacheck.lua: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/ihgg0bzc7rn9cqlpjnjqil43cw2896zl-lua-5.2.3/bin/lua"
checking for references to /build in /nix/store/yywjm0miiknh8plmsvjzwczj0a4i7kwa-lua5.2-luacheck-0.21.2...
/nix/store/yywjm0miiknh8plmsvjzwczj0a4i7kwa-lua5.2-luacheck-0.21.2
```

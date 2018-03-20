From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luacheck: 0.20.0 -> 0.21.2
Date: Tue, 20 Mar 2018 23:33:21 +0000
Message-ID: <37502.c374792917@nixpkgs.nixlore.dev>
In-Reply-To: <37502@nixpkgs.nixlore.dev>
References: <37502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37502#issuecomment-374792917
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37502&attempt_id=11b12f13-0d6c-42b4-a115-078e04177c5c)

Attempted: lua52Packages.luacheck

Partial log (click to expand)
```

Installed luacheck 0.21.2 into /nix/store/p5ygnvvnyyfc2adhkz7vskhka0q6ajhz-lua5.2-luacheck-0.21.2.
Please ensure that /nix/store/p5ygnvvnyyfc2adhkz7vskhka0q6ajhz-lua5.2-luacheck-0.21.2/bin is in PATH.
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p5ygnvvnyyfc2adhkz7vskhka0q6ajhz-lua5.2-luacheck-0.21.2/bin
patching script interpreter paths in /nix/store/p5ygnvvnyyfc2adhkz7vskhka0q6ajhz-lua5.2-luacheck-0.21.2
/nix/store/p5ygnvvnyyfc2adhkz7vskhka0q6ajhz-lua5.2-luacheck-0.21.2/bin/luacheck: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/p5ygnvvnyyfc2adhkz7vskhka0q6ajhz-lua5.2-luacheck-0.21.2/bin/luacheck.lua: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/x07asxaa1m2giq1dlwqk5a5rmvqjm0mm-lua-5.2.3/bin/lua"
/nix/store/p5ygnvvnyyfc2adhkz7vskhka0q6ajhz-lua5.2-luacheck-0.21.2
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.11 -> 2.1.12
Date: Mon, 26 Mar 2018 05:54:44 +0000
Message-ID: <37845.c376054308@nixpkgs.nixlore.dev>
In-Reply-To: <37845@nixpkgs.nixlore.dev>
References: <37845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37845#issuecomment-376054308
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37845&attempt_id=534978a5-c726-44ea-8337-125fd4520d48)

Attempted: talloc

Partial log (click to expand)
```
shrinking /nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12/lib/libtalloc-compat1-2.1.12.so
shrinking /nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12/lib/libtalloc.so.2.1.12
shrinking /nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12/lib/libpytalloc-util.so.2.1.12
shrinking /nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12/lib/python2.7/site-packages/talloc.so
gzipping man pages under /nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12/lib
patching script interpreter paths in /nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12
checking for references to /build in /nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12...
/nix/store/scinsbqmcna4ch1d7yrmbi5zimxjbnzj-talloc-2.1.12
```

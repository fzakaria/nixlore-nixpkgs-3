From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.11 -> 2.1.12
Date: Mon, 26 Mar 2018 05:58:34 +0000
Message-ID: <37845.c376054889@nixpkgs.nixlore.dev>
In-Reply-To: <37845@nixpkgs.nixlore.dev>
References: <37845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37845#issuecomment-376054889
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37845&attempt_id=377a902e-da98-41bc-8d08-89e6f93b7044)

Attempted: talloc

Partial log (click to expand)
```
shrinking /nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12/lib/python2.7/site-packages/talloc.so
shrinking /nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12/lib/libpytalloc-util.so.2.1.12
shrinking /nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12/lib/libtalloc.so.2.1.12
shrinking /nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12/lib/libtalloc-compat1-2.1.12.so
gzipping man pages under /nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12/lib
patching script interpreter paths in /nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12
checking for references to /build in /nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12...
/nix/store/jss6a1nvji4f7gkwc77pn60fmkmmr02h-talloc-2.1.12
```

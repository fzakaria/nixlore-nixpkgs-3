From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] talloc: 2.1.13 -> 2.1.14
Date: Fri, 13 Jul 2018 01:59:42 +0000
Message-ID: <43453.c404702749@nixpkgs.nixlore.dev>
In-Reply-To: <43453@nixpkgs.nixlore.dev>
References: <43453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43453#issuecomment-404702749
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43453&attempt_id=1e1e7396-b9e6-4cb8-b318-f35cec9ddf58)

Attempted: talloc

Partial log (click to expand)
```
* installing pytalloc.h as /nix/store/drdzijmcaa0rk8j6cmwh03llc5ny7d9x-talloc-2.1.14/include/pytalloc.h
Waf: Leaving directory `/private/tmp/nix-build-talloc-2.1.14.drv-0/talloc-2.1.14/bin'
'install' finished successfully (0.377s)
ar: creating archive /nix/store/drdzijmcaa0rk8j6cmwh03llc5ny7d9x-talloc-2.1.14/lib/libtalloc.a
post-installation fixup
gzipping man pages under /nix/store/drdzijmcaa0rk8j6cmwh03llc5ny7d9x-talloc-2.1.14/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/drdzijmcaa0rk8j6cmwh03llc5ny7d9x-talloc-2.1.14/lib
patching script interpreter paths in /nix/store/drdzijmcaa0rk8j6cmwh03llc5ny7d9x-talloc-2.1.14
/nix/store/drdzijmcaa0rk8j6cmwh03llc5ny7d9x-talloc-2.1.14
```

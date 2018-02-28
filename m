From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdb: 1.3.11 -> 1.3.15
Date: Wed, 28 Feb 2018 04:39:25 +0000
Message-ID: <36049.c369119441@nixpkgs.nixlore.dev>
In-Reply-To: <36049@nixpkgs.nixlore.dev>
References: <36049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36049#issuecomment-369119441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36049&attempt_id=1f83bb92-87e0-48fc-b2dd-beeb3caf5fca)

Partial log (click to expand)
```
* installing bin/default/man/tdbbackup.8 as /nix/store/yzjzccchzqslfx92pylkhzvak6zkcbbi-tdb-1.3.15/share/man/man8/tdbbackup.8
* installing bin/default/man/tdbtool.8 as /nix/store/yzjzccchzqslfx92pylkhzvak6zkcbbi-tdb-1.3.15/share/man/man8/tdbtool.8
Waf: Leaving directory `/private/tmp/nix-build-tdb-1.3.15.drv-0/tdb-1.3.15/bin'
'install' finished successfully (2.121s)
post-installation fixup
gzipping man pages under /nix/store/yzjzccchzqslfx92pylkhzvak6zkcbbi-tdb-1.3.15/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yzjzccchzqslfx92pylkhzvak6zkcbbi-tdb-1.3.15/lib  /nix/store/yzjzccchzqslfx92pylkhzvak6zkcbbi-tdb-1.3.15/bin
patching script interpreter paths in /nix/store/yzjzccchzqslfx92pylkhzvak6zkcbbi-tdb-1.3.15
/nix/store/yzjzccchzqslfx92pylkhzvak6zkcbbi-tdb-1.3.15
```

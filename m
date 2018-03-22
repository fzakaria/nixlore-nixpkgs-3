From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.perlldap: init at 0.65
Date: Thu, 22 Mar 2018 11:49:48 +0000
Message-ID: <37603.c375276986@nixpkgs.nixlore.dev>
In-Reply-To: <37603@nixpkgs.nixlore.dev>
References: <37603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37603#issuecomment-375276986
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37603&attempt_id=b394db69-7c8c-4552-9c8c-5cfc63c827b2)

Attempted: smbldaptools, lbdb, smokeping

The following builds were skipped because they don't evaluate on x86_64-darwin: openxpki, john

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-smokeping-2.6.11.drv-0/smokeping-2.6.11'
post-installation fixup
gzipping man pages under /nix/store/hy7h1xg6al5mvlw1d3wp1mpr06j1s92g-smokeping-2.6.11/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hy7h1xg6al5mvlw1d3wp1mpr06j1s92g-smokeping-2.6.11/lib  /nix/store/hy7h1xg6al5mvlw1d3wp1mpr06j1s92g-smokeping-2.6.11/bin
patching script interpreter paths in /nix/store/hy7h1xg6al5mvlw1d3wp1mpr06j1s92g-smokeping-2.6.11
/nix/store/hy7h1xg6al5mvlw1d3wp1mpr06j1s92g-smokeping-2.6.11/htdocs/smokeping.fcgi: interpreter directive changed from "/bin/sh" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/sh"
/nix/store/74npj27vs80aqa22n2jcndwxmjxlr787-smbldap-tools-0.9.11
/nix/store/klbmq67fbbiajb9x8xzc1w769iwp1kah-lbdb-0.46
/nix/store/hy7h1xg6al5mvlw1d3wp1mpr06j1s92g-smokeping-2.6.11
```

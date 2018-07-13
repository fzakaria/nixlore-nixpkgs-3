From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdb: 1.3.15 -> 1.3.16
Date: Fri, 13 Jul 2018 01:56:35 +0000
Message-ID: <43452.c404702346@nixpkgs.nixlore.dev>
In-Reply-To: <43452@nixpkgs.nixlore.dev>
References: <43452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43452#issuecomment-404702346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43452&attempt_id=6fe74ca4-919e-40e8-82d6-84797e8e3f78)

Attempted: tdb

Partial log (click to expand)
```
* installing bin/default/man/tdbbackup.8 as /nix/store/k45xicgypwcifznwhmg29pndj9fsxa4j-tdb-1.3.16/share/man/man8/tdbbackup.8
* installing bin/default/man/tdbtool.8 as /nix/store/k45xicgypwcifznwhmg29pndj9fsxa4j-tdb-1.3.16/share/man/man8/tdbtool.8
Waf: Leaving directory `/private/tmp/nix-build-tdb-1.3.16.drv-0/tdb-1.3.16/bin'
'install' finished successfully (2.482s)
post-installation fixup
gzipping man pages under /nix/store/k45xicgypwcifznwhmg29pndj9fsxa4j-tdb-1.3.16/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/k45xicgypwcifznwhmg29pndj9fsxa4j-tdb-1.3.16/lib  /nix/store/k45xicgypwcifznwhmg29pndj9fsxa4j-tdb-1.3.16/bin
patching script interpreter paths in /nix/store/k45xicgypwcifznwhmg29pndj9fsxa4j-tdb-1.3.16
/nix/store/k45xicgypwcifznwhmg29pndj9fsxa4j-tdb-1.3.16
```

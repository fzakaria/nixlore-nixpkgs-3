From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mozo: 1.20.0 -> 1.20.1
Date: Thu, 28 Jun 2018 01:22:04 +0000
Message-ID: <42691.c400880523@nixpkgs.nixlore.dev>
In-Reply-To: <42691@nixpkgs.nixlore.dev>
References: <42691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42691#issuecomment-400880523
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42691&attempt_id=c481105a-49aa-4cac-8a99-df39622719dc)

Attempted: mate.mozo

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-mozo-1.20.1.drv-0/mozo-1.20.1'
make[1]: Leaving directory '/private/tmp/nix-build-mozo-1.20.1.drv-0/mozo-1.20.1'
glibPreFixupPhase
post-installation fixup
gzipping man pages under /nix/store/ws7jy87s91cz85pzj0w3iv8fw8cqhib0-mozo-1.20.1/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ws7jy87s91cz85pzj0w3iv8fw8cqhib0-mozo-1.20.1/lib  /nix/store/ws7jy87s91cz85pzj0w3iv8fw8cqhib0-mozo-1.20.1/bin
patching script interpreter paths in /nix/store/ws7jy87s91cz85pzj0w3iv8fw8cqhib0-mozo-1.20.1
/nix/store/ws7jy87s91cz85pzj0w3iv8fw8cqhib0-mozo-1.20.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix idris gcc builds on darwin and disable broken package
Date: Sun, 09 Sep 2018 03:06:51 +0000
Message-ID: <46410.c419687364@nixpkgs.nixlore.dev>
In-Reply-To: <46410@nixpkgs.nixlore.dev>
References: <46410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46410#issuecomment-419687364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46410&attempt_id=3cd51d4a-88f6-418b-bc92-af50672eca58)

Attempted: idrisPackages.curses, idrisPackages.eternal, idrisPackages.mhd, idrisPackages.recursion_schemes, idrisPackages.html, idrisPackages.config

Partial log (click to expand)
```
Attempting to install IdrisDocs for MHD in: /nix/store/awlf0n615mgzkv0m0s7ffl24wziwi1rj-idris-mhd-2016-04-22/doc/mhd
Warning: Ignoring empty or non-existing namespace 'MHD.Connection'
Warning: Ignoring empty or non-existing namespace 'MHD.Auth'
Warning: Ignoring empty or non-existing namespace 'HTTP.Status_codes'
Warning: Ignoring empty or non-existing namespace 'HTTP.Headers'
post-installation fixup
moving /nix/store/awlf0n615mgzkv0m0s7ffl24wziwi1rj-idris-mhd-2016-04-22/doc to /nix/store/awlf0n615mgzkv0m0s7ffl24wziwi1rj-idris-mhd-2016-04-22/share/doc
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/awlf0n615mgzkv0m0s7ffl24wziwi1rj-idris-mhd-2016-04-22
error: build of '/nix/store/q8zdvhxdnidhfiffz9jypcy03cxgrih0-idris-config-2017-11-06.drv' failed
```

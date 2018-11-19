From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.breathe: 4.10.0 -> 4.11.0
Date: Mon, 19 Nov 2018 00:10:17 +0000
Message-ID: <50648.c439738913@nixpkgs.nixlore.dev>
In-Reply-To: <50648@nixpkgs.nixlore.dev>
References: <50648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50648#issuecomment-439738913
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50648&attempt_id=6b8fca10-68f2-4fdb-b6c5-920a1b658cd4)

Attempted: python36Packages.breathe

Partial log (click to expand)
```
  The script breathe-apidoc is installed in '/nix/store/s7azwr0pw663xybw40wh5karbykpv7y9-python3.6-breathe-4.11.0/bin' which is not on PATH.
  Consider adding this directory to PATH or, if you prefer to suppress this warning, use --no-warn-script-location.
Successfully installed breathe-4.11.0
/private/tmp/nix-build-python3.6-breathe-4.11.0.drv-0/breathe-4.11.0
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s7azwr0pw663xybw40wh5karbykpv7y9-python3.6-breathe-4.11.0/lib  /nix/store/s7azwr0pw663xybw40wh5karbykpv7y9-python3.6-breathe-4.11.0/bin
patching script interpreter paths in /nix/store/s7azwr0pw663xybw40wh5karbykpv7y9-python3.6-breathe-4.11.0
wrapping `/nix/store/s7azwr0pw663xybw40wh5karbykpv7y9-python3.6-breathe-4.11.0/bin/breathe-apidoc'...
/nix/store/s7azwr0pw663xybw40wh5karbykpv7y9-python3.6-breathe-4.11.0
```

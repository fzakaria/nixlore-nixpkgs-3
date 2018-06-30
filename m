From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbcl: 1.4.7 -> 1.4.9; tested on nixos
Date: Sat, 30 Jun 2018 21:59:22 +0000
Message-ID: <42826.c401568754@nixpkgs.nixlore.dev>
In-Reply-To: <42826@nixpkgs.nixlore.dev>
References: <42826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42826#issuecomment-401568754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42826&attempt_id=6e303649-c221-486b-9349-9d8f5db05c5e)

Attempted: sbcl

Partial log (click to expand)
```
 core and contribs in /nix/store/hgw0w1l64g9sk5cykmknjv0ay9wbmi76-sbcl-1.4.9/lib/sbcl/

Documentation:
 man /nix/store/hgw0w1l64g9sk5cykmknjv0ay9wbmi76-sbcl-1.4.9/share/man/man1/sbcl.1
post-installation fixup
gzipping man pages under /nix/store/hgw0w1l64g9sk5cykmknjv0ay9wbmi76-sbcl-1.4.9/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/hgw0w1l64g9sk5cykmknjv0ay9wbmi76-sbcl-1.4.9/lib  /nix/store/hgw0w1l64g9sk5cykmknjv0ay9wbmi76-sbcl-1.4.9/bin
patching script interpreter paths in /nix/store/hgw0w1l64g9sk5cykmknjv0ay9wbmi76-sbcl-1.4.9
/nix/store/hgw0w1l64g9sk5cykmknjv0ay9wbmi76-sbcl-1.4.9
```

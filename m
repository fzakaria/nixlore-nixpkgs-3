From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clojure: 1.9.0.381 -> 1.9.0.391
Date: Tue, 31 Jul 2018 09:53:51 +0000
Message-ID: <44240.c409164293@nixpkgs.nixlore.dev>
In-Reply-To: <44240@nixpkgs.nixlore.dev>
References: <44240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44240#issuecomment-409164293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44240&attempt_id=4554de77-d47a-4831-bd4d-8a85a3d22da2)

Attempted: clojure

Partial log (click to expand)
```
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/qxzhmfmv8k248m869icyfb2xnj2lc63b-clojure-1.9.0.391/bin
patching script interpreter paths in /nix/store/qxzhmfmv8k248m869icyfb2xnj2lc63b-clojure-1.9.0.391
/nix/store/qxzhmfmv8k248m869icyfb2xnj2lc63b-clojure-1.9.0.391/bin/.clj-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
/nix/store/qxzhmfmv8k248m869icyfb2xnj2lc63b-clojure-1.9.0.391/bin/.clojure-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin/bash"
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/m0qiv8040pxkybmcp7vhzl0q8ia6h5l3-clojure-1.9.0.391-prefix/libexec
patching script interpreter paths in /nix/store/m0qiv8040pxkybmcp7vhzl0q8ia6h5l3-clojure-1.9.0.391-prefix
/nix/store/qxzhmfmv8k248m869icyfb2xnj2lc63b-clojure-1.9.0.391
```

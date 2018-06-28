From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynis: 2.6.4 -> 2.6.5
Date: Thu, 28 Jun 2018 01:19:30 +0000
Message-ID: <42692.c400880113@nixpkgs.nixlore.dev>
In-Reply-To: <42692@nixpkgs.nixlore.dev>
References: <42692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42692#issuecomment-400880113
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42692&attempt_id=b983e4d3-c2b0-4727-acc7-3de2ffe01281)

Attempted: lynis

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/921p0w6dbmzgdzd3jfhr9hir9qv2p5bx-lynis-2.6.5/bin
patching script interpreter paths in /nix/store/921p0w6dbmzgdzd3jfhr9hir9qv2p5bx-lynis-2.6.5
/nix/store/921p0w6dbmzgdzd3jfhr9hir9qv2p5bx-lynis-2.6.5/bin/.lynis-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/sh"
/nix/store/921p0w6dbmzgdzd3jfhr9hir9qv2p5bx-lynis-2.6.5
```

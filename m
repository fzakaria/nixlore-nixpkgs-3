From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmd: 6.4.0 -> 6.5.0
Date: Wed, 27 Jun 2018 23:59:49 +0000
Message-ID: <42685.c400867418@nixpkgs.nixlore.dev>
In-Reply-To: <42685@nixpkgs.nixlore.dev>
References: <42685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42685#issuecomment-400867418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42685&attempt_id=7f4a4632-f2cb-4ad5-9290-817754ca19f1)

Attempted: pmd

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pn4819slbyiyx9k0ylkh6qbhfi2r0pgg-pmd-6.5.0/lib  /nix/store/pn4819slbyiyx9k0ylkh6qbhfi2r0pgg-pmd-6.5.0/bin
patching script interpreter paths in /nix/store/pn4819slbyiyx9k0ylkh6qbhfi2r0pgg-pmd-6.5.0
/nix/store/pn4819slbyiyx9k0ylkh6qbhfi2r0pgg-pmd-6.5.0/bin/run.sh: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/pn4819slbyiyx9k0ylkh6qbhfi2r0pgg-pmd-6.5.0
```

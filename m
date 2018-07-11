From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frostwire-bin: 6.6.7 -> 6.7.0
Date: Wed, 11 Jul 2018 12:25:04 +0000
Message-ID: <43344.c404150422@nixpkgs.nixlore.dev>
In-Reply-To: <43344@nixpkgs.nixlore.dev>
References: <43344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43344#issuecomment-404150422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43344&attempt_id=507883e2-e058-42b1-861a-2f2189d2e500)

Attempted: frostwire-bin

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzl5yyjm1052mkc3gdpywicq171491lf-frostwire-6.7.0/bin
patching script interpreter paths in /nix/store/mzl5yyjm1052mkc3gdpywicq171491lf-frostwire-6.7.0
/nix/store/mzl5yyjm1052mkc3gdpywicq171491lf-frostwire-6.7.0/share/java/frostwire: interpreter directive changed from "/bin/bash" to "/nix/store/q2wqq1k20v8kc3vckapqf5nws30brnni-bash-4.4-p23/bin/bash"
/nix/store/mzl5yyjm1052mkc3gdpywicq171491lf-frostwire-6.7.0
```

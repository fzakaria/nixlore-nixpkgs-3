From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-open: 1.3.1 -> 2.0.0
Date: Thu, 22 Mar 2018 16:23:25 +0000
Message-ID: <37632.c375368065@nixpkgs.nixlore.dev>
In-Reply-To: <37632@nixpkgs.nixlore.dev>
References: <37632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37632#issuecomment-375368065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37632&attempt_id=5b3f9f35-3593-4b33-84c5-34484c9aaef4)

Attempted: gitAndTools.git-open

Partial log (click to expand)
```
no configure script, doing nothing
building
no Makefile, doing nothing
installing
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2mh1vm9xlvqnr2mmrax75cqqfq6nw98c-git-open-2.0.0/bin
patching script interpreter paths in /nix/store/2mh1vm9xlvqnr2mmrax75cqqfq6nw98c-git-open-2.0.0
/nix/store/2mh1vm9xlvqnr2mmrax75cqqfq6nw98c-git-open-2.0.0/bin/.git-open-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/2mh1vm9xlvqnr2mmrax75cqqfq6nw98c-git-open-2.0.0
```

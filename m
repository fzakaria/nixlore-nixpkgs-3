From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.igraph: fix Darwin build
Date: Wed, 20 Jun 2018 17:49:49 +0000
Message-ID: <42290.c398838872@nixpkgs.nixlore.dev>
In-Reply-To: <42290@nixpkgs.nixlore.dev>
References: <42290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42290#issuecomment-398838872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42290&attempt_id=84264ce8-297f-4f8b-a840-a5e9d88f1013)

Attempted: rPackages.igraph

Partial log (click to expand)
```
** byte-compile and prepare package for lazy loading
** help
*** installing help indices
** building package indices
** testing if installed package can be loaded
* DONE (igraph)
post-installation fixup
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jns9nscb3m2hmaq0h9bbm2nx9wd2rmab-r-igraph-1.2.1
/nix/store/jns9nscb3m2hmaq0h9bbm2nx9wd2rmab-r-igraph-1.2.1
```

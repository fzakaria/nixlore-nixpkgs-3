From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xfitter: runtime fixes
Date: Thu, 18 Oct 2018 18:41:05 +0000
Message-ID: <48675.c431118166@nixpkgs.nixlore.dev>
In-Reply-To: <48675@nixpkgs.nixlore.dev>
References: <48675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48675#issuecomment-431118166
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48675&attempt_id=54c8ba84-3d2b-4b77-8aad-3ac0d922b2b8)

Attempted: qcdnum, xfitter

Partial log (click to expand)
```
/nix/store/3g9yrjv8h592nbry3xp3rjhdc6nfp79x-root-6.12.06/etc/vmc/g4_makedist.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/3g9yrjv8h592nbry3xp3rjhdc6nfp79x-root-6.12.06/etc/vmc/makedist.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/3g9yrjv8h592nbry3xp3rjhdc6nfp79x-root-6.12.06/etc/daemons/proofd.rc.d: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/3g9yrjv8h592nbry3xp3rjhdc6nfp79x-root-6.12.06/etc/daemons/rootd.rc.d: interpreter directive changed from " /bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/3g9yrjv8h592nbry3xp3rjhdc6nfp79x-root-6.12.06/etc/dictpch/makepch.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/74b1xd5srd6ja54xwznvbrd5hcfl6k1n-python-2.7.15/bin/python"
/nix/store/3g9yrjv8h592nbry3xp3rjhdc6nfp79x-root-6.12.06/etc/dictpch/makepch.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/3g9yrjv8h592nbry3xp3rjhdc6nfp79x-root-6.12.06...
cannot build derivation '/nix/store/1npqm2jzza2kc6cbcf2dci1w1ncfqfcr-apfelgrid-1.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/sxp2rlc3wl0y7qnzzhc6qjdicklf0sip-xfitter-2.0.0.drv': 3 dependencies couldn't be built
error: build of '/nix/store/sxp2rlc3wl0y7qnzzhc6qjdicklf0sip-xfitter-2.0.0.drv' failed
```

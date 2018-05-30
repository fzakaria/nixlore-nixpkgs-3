From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshift: fix mkdir command
Date: Wed, 30 May 2018 23:27:42 +0000
Message-ID: <41274.c393351557@nixpkgs.nixlore.dev>
In-Reply-To: <41274@nixpkgs.nixlore.dev>
References: <41274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41274#issuecomment-393351557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41274&attempt_id=8098edf9-d296-4546-8d21-642ba2c96765)

Attempted: openshift

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cfy5791igrz91wbc9035xvmdrc9yqbqh-openshift-origin-3.9.0
shrinking /nix/store/cfy5791igrz91wbc9035xvmdrc9yqbqh-openshift-origin-3.9.0/bin/oc
shrinking /nix/store/cfy5791igrz91wbc9035xvmdrc9yqbqh-openshift-origin-3.9.0/bin/openshift
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cfy5791igrz91wbc9035xvmdrc9yqbqh-openshift-origin-3.9.0/bin
patching script interpreter paths in /nix/store/cfy5791igrz91wbc9035xvmdrc9yqbqh-openshift-origin-3.9.0
checking for references to /build in /nix/store/cfy5791igrz91wbc9035xvmdrc9yqbqh-openshift-origin-3.9.0...
/nix/store/cfy5791igrz91wbc9035xvmdrc9yqbqh-openshift-origin-3.9.0
```

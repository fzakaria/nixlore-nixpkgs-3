From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.containers: make available for Coq 8.7
Date: Wed, 14 Mar 2018 08:40:45 +0000
Message-ID: <36965.c372944218@nixpkgs.nixlore.dev>
In-Reply-To: <36965@nixpkgs.nixlore.dev>
References: <36965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36965#issuecomment-372944218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36965&attempt_id=617c0e84-2ec8-46fa-9b06-5ae6e4ae7f95)

Attempted: coqPackages_8_6.contribs.containers, coqPackages_8_7.contribs.containers

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-coq8.7-containers-20180313.drv-0/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/6yrk047zhn5dzy5mfmdz2s0ask1wqlvh-coq8.7-containers-20180313
shrinking /nix/store/6yrk047zhn5dzy5mfmdz2s0ask1wqlvh-coq8.7-containers-20180313/lib/coq/8.7/user-contrib/Containers/containers_plugin.cmxs
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/6yrk047zhn5dzy5mfmdz2s0ask1wqlvh-coq8.7-containers-20180313/lib 
patching script interpreter paths in /nix/store/6yrk047zhn5dzy5mfmdz2s0ask1wqlvh-coq8.7-containers-20180313
checking for references to /tmp/nix-build-coq8.7-containers-20180313.drv-0 in /nix/store/6yrk047zhn5dzy5mfmdz2s0ask1wqlvh-coq8.7-containers-20180313...
/nix/store/60ig0rabcabz6bii9k1a0agxk03lnv3f-coq8.6-containers-8.6.0
/nix/store/6yrk047zhn5dzy5mfmdz2s0ask1wqlvh-coq8.7-containers-20180313
```

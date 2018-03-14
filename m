From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.containers: make available for Coq 8.7
Date: Wed, 14 Mar 2018 08:51:32 +0000
Message-ID: <36965.c372946916@nixpkgs.nixlore.dev>
In-Reply-To: <36965@nixpkgs.nixlore.dev>
References: <36965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36965#issuecomment-372946916
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36965&attempt_id=ec9179e8-d79b-43a7-823a-7dd35d9187c8)

Attempted: coqPackages_8_6.contribs.containers, coqPackages_8_7.contribs.containers

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8qwm3bx6mli5q9ri7w8k9k5ndzssabj5-coq8.6-containers-8.6.0
shrinking /nix/store/8qwm3bx6mli5q9ri7w8k9k5ndzssabj5-coq8.6-containers-8.6.0/lib/coq/8.6/user-contrib/Containers/containers_plugin.cmxs
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/8qwm3bx6mli5q9ri7w8k9k5ndzssabj5-coq8.6-containers-8.6.0/lib
patching script interpreter paths in /nix/store/8qwm3bx6mli5q9ri7w8k9k5ndzssabj5-coq8.6-containers-8.6.0
checking for references to /build in /nix/store/8qwm3bx6mli5q9ri7w8k9k5ndzssabj5-coq8.6-containers-8.6.0...
/nix/store/8qwm3bx6mli5q9ri7w8k9k5ndzssabj5-coq8.6-containers-8.6.0
/nix/store/4g6k75mls9qx72svf8y613pz1vxd1ldj-coq8.7-containers-20180313
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdocker: init at unstable-2018-07-17
Date: Fri, 20 Jul 2018 06:27:23 +0000
Message-ID: <43686.c406501687@nixpkgs.nixlore.dev>
In-Reply-To: <43686@nixpkgs.nixlore.dev>
References: <43686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43686#issuecomment-406501687
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43686&attempt_id=dd625f82-22e9-4c2b-8beb-73492dfc4cd1)

Attempted: rdocker

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9zb41kc88i14p4n35m6r5v0z6c3lfl2y-rdocker-unstable-2018-07-17
strip is /nix/store/7iyn7gn33i7xxjgmwf25k20246y6nd9d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9zb41kc88i14p4n35m6r5v0z6c3lfl2y-rdocker-unstable-2018-07-17/bin
patching script interpreter paths in /nix/store/9zb41kc88i14p4n35m6r5v0z6c3lfl2y-rdocker-unstable-2018-07-17
/nix/store/9zb41kc88i14p4n35m6r5v0z6c3lfl2y-rdocker-unstable-2018-07-17/bin/rdocker: interpreter directive changed from "/bin/bash" to "/nix/store/3swzdhnphnbxjcyx2bkk1gh9k8gi3kl6-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9zb41kc88i14p4n35m6r5v0z6c3lfl2y-rdocker-unstable-2018-07-17...
/nix/store/9zb41kc88i14p4n35m6r5v0z6c3lfl2y-rdocker-unstable-2018-07-17
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.singledispatch: move expression
Date: Wed, 08 Aug 2018 20:39:24 +0000
Message-ID: <44654.c411544557@nixpkgs.nixlore.dev>
In-Reply-To: <44654@nixpkgs.nixlore.dev>
References: <44654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44654#issuecomment-411544557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44654&attempt_id=8db54b33-6bfd-4ce7-8c80-997962feec4b)

Attempted: python2.pkgs.singledispatch, python3.pkgs.singledispatch

Partial log (click to expand)
```
Successfully installed singledispatch-3.4.0.3
/build/singledispatch-3.4.0.3
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dhimr2j23rn6nnpbv0y9zr81718xy00w-python3.6-singledispatch-3.4.0.3
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dhimr2j23rn6nnpbv0y9zr81718xy00w-python3.6-singledispatch-3.4.0.3/lib
patching script interpreter paths in /nix/store/dhimr2j23rn6nnpbv0y9zr81718xy00w-python3.6-singledispatch-3.4.0.3
checking for references to /build in /nix/store/dhimr2j23rn6nnpbv0y9zr81718xy00w-python3.6-singledispatch-3.4.0.3...
/nix/store/djh59gy2bw5lsfl79nclnbhznklf8cdk-python2.7-singledispatch-3.4.0.3
/nix/store/dhimr2j23rn6nnpbv0y9zr81718xy00w-python3.6-singledispatch-3.4.0.3
```

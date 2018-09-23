From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.block-io: init at 1.1.8
Date: Sun, 23 Sep 2018 07:27:44 +0000
Message-ID: <42619.c423797466@nixpkgs.nixlore.dev>
In-Reply-To: <42619@nixpkgs.nixlore.dev>
References: <42619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42619#issuecomment-423797466
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42619&attempt_id=06d72dcd-cd9b-4b95-bfe5-2f0546b402bf)

Attempted: pythonPackages.block-io, pythonPackages.base58, python3Packages.block-io, python3Packages.base58

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g81k5zj9khwfhq9yqcy05nrqrh867jvv-python3.6-block-io-1.1.8
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g81k5zj9khwfhq9yqcy05nrqrh867jvv-python3.6-block-io-1.1.8/lib
patching script interpreter paths in /nix/store/g81k5zj9khwfhq9yqcy05nrqrh867jvv-python3.6-block-io-1.1.8
checking for references to /build in /nix/store/g81k5zj9khwfhq9yqcy05nrqrh867jvv-python3.6-block-io-1.1.8...
/nix/store/qf4qziqay2r77rbzgfw92im4m6mjfh73-python2.7-block-io-1.1.8
/nix/store/ibdqbqa2cg15isdrbslhsa829pzw3dic-python2.7-base58-1.0.0
/nix/store/g81k5zj9khwfhq9yqcy05nrqrh867jvv-python3.6-block-io-1.1.8
/nix/store/aljlyml8245dsa0aczgg10bwaqbw9098-python3.6-base58-1.0.0
```

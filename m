From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async_generator: fix build on python3.5
Date: Mon, 12 Nov 2018 23:26:53 +0000
Message-ID: <50285.c438067921@nixpkgs.nixlore.dev>
In-Reply-To: <50285@nixpkgs.nixlore.dev>
References: <50285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50285#issuecomment-438067921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50285&attempt_id=b2076312-31bd-4507-acb1-70a887057019)

Attempted: python35Packages.async_generator

Partial log (click to expand)
```
Installing collected packages: async-generator
Successfully installed async-generator-1.10
/build/async_generator-1.10
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qc8cpb75cf3j2bl6h5jr0da5qx8h68lh-python3.5-async_generator-1.10
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qc8cpb75cf3j2bl6h5jr0da5qx8h68lh-python3.5-async_generator-1.10/lib
patching script interpreter paths in /nix/store/qc8cpb75cf3j2bl6h5jr0da5qx8h68lh-python3.5-async_generator-1.10
checking for references to /build in /nix/store/qc8cpb75cf3j2bl6h5jr0da5qx8h68lh-python3.5-async_generator-1.10...
/nix/store/qc8cpb75cf3j2bl6h5jr0da5qx8h68lh-python3.5-async_generator-1.10
```

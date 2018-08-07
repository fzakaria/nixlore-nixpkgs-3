From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm: 0.92.1 -> 0.93.1
Date: Tue, 07 Aug 2018 06:27:50 +0000
Message-ID: <44591.c410947920@nixpkgs.nixlore.dev>
In-Reply-To: <44591@nixpkgs.nixlore.dev>
References: <44591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44591#issuecomment-410947920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44591&attempt_id=4717e072-58c4-4988-a90d-a0fbe7a68239)

Attempted: quakespasm

Partial log (click to expand)
```
install flags: SHELL=/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin/bash install
cp quakespasm /nix/store/h9fihqy64bsnsidvxx0y7hy842g1nhxn-quakespasm-0.93.1/bin/quake
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h9fihqy64bsnsidvxx0y7hy842g1nhxn-quakespasm-0.93.1
shrinking /nix/store/h9fihqy64bsnsidvxx0y7hy842g1nhxn-quakespasm-0.93.1/bin/quake
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9fihqy64bsnsidvxx0y7hy842g1nhxn-quakespasm-0.93.1/bin
patching script interpreter paths in /nix/store/h9fihqy64bsnsidvxx0y7hy842g1nhxn-quakespasm-0.93.1
checking for references to /build in /nix/store/h9fihqy64bsnsidvxx0y7hy842g1nhxn-quakespasm-0.93.1...
/nix/store/h9fihqy64bsnsidvxx0y7hy842g1nhxn-quakespasm-0.93.1
```

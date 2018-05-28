From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Python: interpreter changes and package updates
Date: Mon, 28 May 2018 12:36:42 +0000
Message-ID: <41177.c392515896@nixpkgs.nixlore.dev>
In-Reply-To: <41177@nixpkgs.nixlore.dev>
References: <41177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41177#issuecomment-392515896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41177&attempt_id=162fce7b-b0b8-4abc-ba22-ad1ad480a1f0)

Attempted: busybox, python

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4
shrinking /nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4/bin/busybox
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4/bin  /nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4/sbin
patching script interpreter paths in /nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4
checking for references to /build in /nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4...
moving /nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4/sbin/* to /nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4/bin
/nix/store/rwkp3ip28d0w6idpw19k1cx3jhv0fscw-busybox-1.28.4
/nix/store/3zc1jxxz3xg93bvsp0gapm9pib9s054l-python-2.7.15
```

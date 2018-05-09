From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.0 -> 0.3.1
Date: Wed, 09 May 2018 11:22:19 +0000
Message-ID: <40215.c387707444@nixpkgs.nixlore.dev>
In-Reply-To: <40215@nixpkgs.nixlore.dev>
References: <40215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40215#issuecomment-387707444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40215&attempt_id=5e7867ee-a2cd-4dd1-9a84-44cd5e46ee12)

Attempted: nix-pin

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k5x8i2lrd8z6bgl6jlraxahc9kwizvqy-nix-pin-0.3.1
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k5x8i2lrd8z6bgl6jlraxahc9kwizvqy-nix-pin-0.3.1/bin
patching script interpreter paths in /nix/store/k5x8i2lrd8z6bgl6jlraxahc9kwizvqy-nix-pin-0.3.1
/nix/store/k5x8i2lrd8z6bgl6jlraxahc9kwizvqy-nix-pin-0.3.1/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/wsqdmbvnl02jfl2897nfwx407plj79dp-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/k5x8i2lrd8z6bgl6jlraxahc9kwizvqy-nix-pin-0.3.1...
/nix/store/k5x8i2lrd8z6bgl6jlraxahc9kwizvqy-nix-pin-0.3.1
```

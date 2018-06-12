From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: init at 0.3.0
Date: Tue, 12 Jun 2018 13:13:14 +0000
Message-ID: <41877.c396584278@nixpkgs.nixlore.dev>
In-Reply-To: <41877@nixpkgs.nixlore.dev>
References: <41877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41877#issuecomment-396584278
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41877&attempt_id=8a2ab582-63e2-4558-a8fe-6af9694ee58a)

Attempted: aws-sam-cli

Partial log (click to expand)
```
Successfully installed aws-sam-cli-0.3.0
/build/aws-sam-cli-0.3.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8nvqka638m00d87srz8hkb600b072bcx-aws-sam-cli-0.3.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8nvqka638m00d87srz8hkb600b072bcx-aws-sam-cli-0.3.0/lib  /nix/store/8nvqka638m00d87srz8hkb600b072bcx-aws-sam-cli-0.3.0/bin
patching script interpreter paths in /nix/store/8nvqka638m00d87srz8hkb600b072bcx-aws-sam-cli-0.3.0
checking for references to /build in /nix/store/8nvqka638m00d87srz8hkb600b072bcx-aws-sam-cli-0.3.0...
wrapping `/nix/store/8nvqka638m00d87srz8hkb600b072bcx-aws-sam-cli-0.3.0/bin/sam'...
/nix/store/8nvqka638m00d87srz8hkb600b072bcx-aws-sam-cli-0.3.0
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-pin: 0.3.4 -> 0.4.0
Date: Thu, 20 Sep 2018 17:39:26 +0000
Message-ID: <46955.c423270861@nixpkgs.nixlore.dev>
In-Reply-To: <46955@nixpkgs.nixlore.dev>
References: <46955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46955#issuecomment-423270861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46955&attempt_id=e21e5c90-1c0b-47ae-8d13-ebf0e780eacb)

Attempted: nix-pin

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1k0k5157r861xaq03ii55kzc9sacf3dc-nix-pin-0.4.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1k0k5157r861xaq03ii55kzc9sacf3dc-nix-pin-0.4.0/bin
patching script interpreter paths in /nix/store/1k0k5157r861xaq03ii55kzc9sacf3dc-nix-pin-0.4.0
/nix/store/1k0k5157r861xaq03ii55kzc9sacf3dc-nix-pin-0.4.0/bin/.nix-pin-wrapped: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/1k0k5157r861xaq03ii55kzc9sacf3dc-nix-pin-0.4.0...
/nix/store/1k0k5157r861xaq03ii55kzc9sacf3dc-nix-pin-0.4.0
```

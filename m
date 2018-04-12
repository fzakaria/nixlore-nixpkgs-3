From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: fix build on darwin
Date: Thu, 12 Apr 2018 11:13:29 +0000
Message-ID: <38826.c380768904@nixpkgs.nixlore.dev>
In-Reply-To: <38826@nixpkgs.nixlore.dev>
References: <38826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38826#issuecomment-380768904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38826&attempt_id=0386cf76-6acc-4a01-b5a9-f6a712beaeec)

Attempted: yosys

Partial log (click to expand)
```
shrinking /nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21/bin/yosys
shrinking /nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21/bin/yosys-filterlib
shrinking /nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21/bin/yosys-abc
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21/bin
patching script interpreter paths in /nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21
/nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21/bin/yosys-smtbmc: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/96wn2gz3mwi71gwcrvpfg39bsymd7gqx-python3-3.6.5/bin/python3"
/nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21/bin/yosys-config: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /tmp/nix-build-yosys-2018.03.21.drv-0 in /nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21...
/nix/store/bmvwwrvfl03381vzhmdgf5cpy1l76w62-yosys-2018.03.21
```

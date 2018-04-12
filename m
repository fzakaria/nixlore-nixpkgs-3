From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: fix build on darwin
Date: Thu, 12 Apr 2018 08:11:58 +0000
Message-ID: <38826.c380717018@nixpkgs.nixlore.dev>
In-Reply-To: <38826@nixpkgs.nixlore.dev>
References: <38826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38826#issuecomment-380717018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38826&attempt_id=fefb252d-b64c-4ad2-8e76-3066f43830df)

Attempted: yosys

Partial log (click to expand)
```
shrinking /nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21/bin/yosys-filterlib
shrinking /nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21/bin/yosys-abc
shrinking /nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21/bin/yosys
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21/bin
patching script interpreter paths in /nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21
/nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21/bin/yosys-smtbmc: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/bin/python3"
/nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21/bin/yosys-config: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21...
/nix/store/zlwwc2dhdfh5xsb6268k0h4lkndmggfx-yosys-2018.03.21
```

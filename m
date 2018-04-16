From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: fix build on darwin
Date: Mon, 16 Apr 2018 12:05:38 +0000
Message-ID: <38826.c381576345@nixpkgs.nixlore.dev>
In-Reply-To: <38826@nixpkgs.nixlore.dev>
References: <38826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38826#issuecomment-381576345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38826&attempt_id=bedf7773-8132-4136-9c8b-57ab23d0778f)

Attempted: symbiyosys, yosys

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/v6pzsb8hv4kd17fgkrnaflvpprrqhbml-symbiyosys-2018.03.21/bin/sby
/nix/store/v6pzsb8hv4kd17fgkrnaflvpprrqhbml-symbiyosys-2018.03.21/bin/sby: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/bin/python3"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/v6pzsb8hv4kd17fgkrnaflvpprrqhbml-symbiyosys-2018.03.21
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v6pzsb8hv4kd17fgkrnaflvpprrqhbml-symbiyosys-2018.03.21/bin
patching script interpreter paths in /nix/store/v6pzsb8hv4kd17fgkrnaflvpprrqhbml-symbiyosys-2018.03.21
checking for references to /build in /nix/store/v6pzsb8hv4kd17fgkrnaflvpprrqhbml-symbiyosys-2018.03.21...
/nix/store/v6pzsb8hv4kd17fgkrnaflvpprrqhbml-symbiyosys-2018.03.21
/nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21
```

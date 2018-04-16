From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: fix build on darwin
Date: Mon, 16 Apr 2018 09:45:32 +0000
Message-ID: <38826.c381542600@nixpkgs.nixlore.dev>
In-Reply-To: <38826@nixpkgs.nixlore.dev>
References: <38826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38826#issuecomment-381542600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38826&attempt_id=eefbd5b7-81ad-4271-89a6-97323ec04a8e)

Attempted: yosys

Partial log (click to expand)
```
shrinking /nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21/bin/yosys-filterlib
shrinking /nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21/bin/yosys-abc
shrinking /nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21/bin/yosys
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21/bin
patching script interpreter paths in /nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21
/nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21/bin/yosys-smtbmc: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/qxix1jzfslmcbd75b024sgz704r94qxl-python3-3.6.5/bin/python3"
/nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21/bin/yosys-config: interpreter directive changed from "/bin/bash" to "/nix/store/adw9jx59wnrh5659wz43nbjya3m4b3gl-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21...
/nix/store/8p25wqryrc0yyn4xgabiyxyc13dyzgkp-yosys-2018.03.21
```

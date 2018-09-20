From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: 19 -> 20
Date: Thu, 20 Sep 2018 14:05:48 +0000
Message-ID: <46969.c423196234@nixpkgs.nixlore.dev>
In-Reply-To: <46969@nixpkgs.nixlore.dev>
References: <46969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46969#issuecomment-423196234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46969&attempt_id=cd749764-acb4-4dfe-807f-8b4a7ed703a0)

Attempted: openmpi

Partial log (click to expand)
```
shrinking /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0/lib/libopen-rte.so.40.10.0
shrinking /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0/lib/libompitrace.so.40.10.0
shrinking /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0/lib/libmpi_mpifh.so.40.10.0
shrinking /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0/lib/openmpi/libompi_dbg_msgq.so
gzipping man pages under /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0/lib  /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0/bin
patching script interpreter paths in /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0
checking for references to /build in /nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0...
/nix/store/5m4f06r2a7jj56bfbk4qkn1hlid66di8-openmpi-3.1.0
```

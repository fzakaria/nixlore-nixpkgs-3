From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pciutils: 3.6.0 -> 3.6.1
Date: Wed, 18 Jul 2018 19:19:37 +0000
Message-ID: <43741.c406044596@nixpkgs.nixlore.dev>
In-Reply-To: <43741@nixpkgs.nixlore.dev>
References: <43741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43741#issuecomment-406044596
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43741&attempt_id=5978bcd1-ba1e-46a3-ac8c-482cdc1f72c3)

Attempted: pciutils

Partial log (click to expand)
```
shrinking /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1/sbin/setpci
shrinking /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1/sbin/lspci
shrinking /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1/lib/libpci.so.3.6.1
gzipping man pages under /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1/share/man/
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1/lib  /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1/sbin
patching script interpreter paths in /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1
checking for references to /build in /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1...
moving /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1/sbin/* to /nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1/bin
/nix/store/fs3k39w59k2mnvkbdz0c0q364hpsnnmy-pciutils-3.6.1
```

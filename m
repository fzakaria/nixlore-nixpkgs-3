From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180519 -> 0.0.20180524
Date: Mon, 28 May 2018 12:58:17 +0000
Message-ID: <41031.c392520503@nixpkgs.nixlore.dev>
In-Reply-To: <41031@nixpkgs.nixlore.dev>
References: <41031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41031#issuecomment-392520503
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41031&attempt_id=34dd69ed-779e-42b6-8dbf-06d48c44ed69)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.44
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zakkr82rvzj60z72amr1knxy2akcabnx-wireguard-0.0.20180524
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zakkr82rvzj60z72amr1knxy2akcabnx-wireguard-0.0.20180524/lib
patching script interpreter paths in /nix/store/zakkr82rvzj60z72amr1knxy2akcabnx-wireguard-0.0.20180524
checking for references to /build in /nix/store/zakkr82rvzj60z72amr1knxy2akcabnx-wireguard-0.0.20180524...
/nix/store/zakkr82rvzj60z72amr1knxy2akcabnx-wireguard-0.0.20180524
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180118 -> 0.0.20180202
Date: Mon, 05 Feb 2018 13:04:42 +0000
Message-ID: <34621.c363078811@nixpkgs.nixlore.dev>
In-Reply-To: <34621@nixpkgs.nixlore.dev>
References: <34621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34621#issuecomment-363078811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34621&attempt_id=none)

Partial log (click to expand)
```
install flags: install
  INSTALL /tmp/nix-build-wireguard-0.0.20180202.drv-0/WireGuard-0.0.20180202/src/wireguard.ko
  DEPMOD  4.15.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/87s2riji72md3axn42dbc8jlf2yaddkn-wireguard-0.0.20180202
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/87s2riji72md3axn42dbc8jlf2yaddkn-wireguard-0.0.20180202/lib 
patching script interpreter paths in /nix/store/87s2riji72md3axn42dbc8jlf2yaddkn-wireguard-0.0.20180202
checking for references to /tmp/nix-build-wireguard-0.0.20180202.drv-0 in /nix/store/87s2riji72md3axn42dbc8jlf2yaddkn-wireguard-0.0.20180202...
error: build of ‘/nix/store/zxwnbmlgxqp3r6ys23hjrgvai166dd00-wireguard-0.0.20180202.drv’ failed
```

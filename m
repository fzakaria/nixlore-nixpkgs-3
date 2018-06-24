From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180613 -> 0.0.20180620
Date: Sun, 24 Jun 2018 17:29:28 +0000
Message-ID: <42438.c399773004@nixpkgs.nixlore.dev>
In-Reply-To: <42438@nixpkgs.nixlore.dev>
References: <42438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42438#issuecomment-399773004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42438&attempt_id=bb58f795-8220-44d0-834d-dc403d9bae38)

Attempted: linuxPackages.wireguard, wireguard-tools

Partial log (click to expand)
```
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.51
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xvv15kzrqwg4xrggbh3xnxc4h48rhv0g-wireguard-0.0.20180620
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xvv15kzrqwg4xrggbh3xnxc4h48rhv0g-wireguard-0.0.20180620/lib
patching script interpreter paths in /nix/store/xvv15kzrqwg4xrggbh3xnxc4h48rhv0g-wireguard-0.0.20180620
checking for references to /build in /nix/store/xvv15kzrqwg4xrggbh3xnxc4h48rhv0g-wireguard-0.0.20180620...
/nix/store/xvv15kzrqwg4xrggbh3xnxc4h48rhv0g-wireguard-0.0.20180620
/nix/store/m3m6820z1xds9lklk05mgkvjp3ph3lfa-wireguard-tools-0.0.20180620
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20180420 -> 0.0.20180514
Date: Thu, 17 May 2018 06:38:24 +0000
Message-ID: <40631.c389760835@nixpkgs.nixlore.dev>
In-Reply-To: <40631@nixpkgs.nixlore.dev>
References: <40631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40631#issuecomment-389760835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40631&attempt_id=e7f0ac7b-e0c5-4297-bdc9-b2c175e5b6dd)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/WireGuard-0.0.20180514/src/wireguard.ko
  DEPMOD  4.14.41
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/w9mj1qdbv3sqqci56ggszwj1xra5kism-wireguard-0.0.20180514
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/w9mj1qdbv3sqqci56ggszwj1xra5kism-wireguard-0.0.20180514/lib
patching script interpreter paths in /nix/store/w9mj1qdbv3sqqci56ggszwj1xra5kism-wireguard-0.0.20180514
checking for references to /build in /nix/store/w9mj1qdbv3sqqci56ggszwj1xra5kism-wireguard-0.0.20180514...
/nix/store/w9mj1qdbv3sqqci56ggszwj1xra5kism-wireguard-0.0.20180514
```

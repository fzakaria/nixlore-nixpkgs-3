From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20180413 -> 0.0.20180420
Date: Mon, 30 Apr 2018 16:14:26 +0000
Message-ID: <39722.c385448401@nixpkgs.nixlore.dev>
In-Reply-To: <39722@nixpkgs.nixlore.dev>
References: <39722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39722#issuecomment-385448401
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39722&attempt_id=94bd69c4-5369-4a85-808a-00eb418ee407)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/WireGuard-0.0.20180420/src/wireguard.ko
  DEPMOD  4.14.38
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/38dlam5znkkgk4sgmx8lp13xm4gz6mfz-wireguard-0.0.20180420
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/38dlam5znkkgk4sgmx8lp13xm4gz6mfz-wireguard-0.0.20180420/lib
patching script interpreter paths in /nix/store/38dlam5znkkgk4sgmx8lp13xm4gz6mfz-wireguard-0.0.20180420
checking for references to /build in /nix/store/38dlam5znkkgk4sgmx8lp13xm4gz6mfz-wireguard-0.0.20180420...
/nix/store/38dlam5znkkgk4sgmx8lp13xm4gz6mfz-wireguard-0.0.20180420
```

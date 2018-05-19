From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 09:53:19 +0000
Message-ID: <40744.c390393811@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390393811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=b4f91f2e-601b-4349-b86d-2563bb216adc)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/WireGuard-0.0.20180514/src/wireguard.ko
  DEPMOD  4.14.41
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/50y1qgy3q238g88qd8jr73nh3jzr27j1-wireguard-0.0.20180514
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/50y1qgy3q238g88qd8jr73nh3jzr27j1-wireguard-0.0.20180514/lib
patching script interpreter paths in /nix/store/50y1qgy3q238g88qd8jr73nh3jzr27j1-wireguard-0.0.20180514
checking for references to /build in /nix/store/50y1qgy3q238g88qd8jr73nh3jzr27j1-wireguard-0.0.20180514...
/nix/store/50y1qgy3q238g88qd8jr73nh3jzr27j1-wireguard-0.0.20180514
```

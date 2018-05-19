From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 15:22:21 +0000
Message-ID: <40744.c390412065@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390412065
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=4c03eed9-f20a-4dc3-acea-fff017015d7a)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.41
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ahjfaphczn03lb2qlm4mmdhby0s0gb6j-wireguard-0.0.20180514
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ahjfaphczn03lb2qlm4mmdhby0s0gb6j-wireguard-0.0.20180514/lib
patching script interpreter paths in /nix/store/ahjfaphczn03lb2qlm4mmdhby0s0gb6j-wireguard-0.0.20180514
checking for references to /build in /nix/store/ahjfaphczn03lb2qlm4mmdhby0s0gb6j-wireguard-0.0.20180514...
/nix/store/ahjfaphczn03lb2qlm4mmdhby0s0gb6j-wireguard-0.0.20180514
```

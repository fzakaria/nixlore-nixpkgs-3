From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WireGuard: Make tools available on other platforms
Date: Sat, 19 May 2018 15:22:55 +0000
Message-ID: <40744.c390412105@nixpkgs.nixlore.dev>
In-Reply-To: <40744@nixpkgs.nixlore.dev>
References: <40744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40744#issuecomment-390412105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40744&attempt_id=3c9ff0b6-ba37-41e2-9bad-f7fa69391175)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.41
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kvpw2876h636bnnfs99bnqjw5hi6b2s8-wireguard-0.0.20180514
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kvpw2876h636bnnfs99bnqjw5hi6b2s8-wireguard-0.0.20180514/lib
patching script interpreter paths in /nix/store/kvpw2876h636bnnfs99bnqjw5hi6b2s8-wireguard-0.0.20180514
checking for references to /build in /nix/store/kvpw2876h636bnnfs99bnqjw5hi6b2s8-wireguard-0.0.20180514...
/nix/store/kvpw2876h636bnnfs99bnqjw5hi6b2s8-wireguard-0.0.20180514
```

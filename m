From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20180519 -> 0.0.20180524
Date: Mon, 28 May 2018 12:58:33 +0000
Message-ID: <41031.c392520547@nixpkgs.nixlore.dev>
In-Reply-To: <41031@nixpkgs.nixlore.dev>
References: <41031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41031#issuecomment-392520547
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41031&attempt_id=a9cb5766-ecdf-4fce-a3c8-731ccdc714cd)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.44
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mz463kfcz56mk0zhrfw0m8w6hmgihla9-wireguard-0.0.20180524
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mz463kfcz56mk0zhrfw0m8w6hmgihla9-wireguard-0.0.20180524/lib
patching script interpreter paths in /nix/store/mz463kfcz56mk0zhrfw0m8w6hmgihla9-wireguard-0.0.20180524
checking for references to /build in /nix/store/mz463kfcz56mk0zhrfw0m8w6hmgihla9-wireguard-0.0.20180524...
/nix/store/mz463kfcz56mk0zhrfw0m8w6hmgihla9-wireguard-0.0.20180524
```

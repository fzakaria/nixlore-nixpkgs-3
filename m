From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.wireguard: 0.0.20180304 -> 0.0.20180413
Date: Tue, 17 Apr 2018 02:36:07 +0000
Message-ID: <39035.c381812735@nixpkgs.nixlore.dev>
In-Reply-To: <39035@nixpkgs.nixlore.dev>
References: <39035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39035#issuecomment-381812735
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39035&attempt_id=b827afa5-0ef3-402a-ace8-db796ea8bac8)

Attempted: linuxPackages.wireguard

Partial log (click to expand)
```
install flags: install
  INSTALL /build/WireGuard-0.0.20180413/src/wireguard.ko
  DEPMOD  4.14.34
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/0wsbdad9jj57hhd73mpga9vqhnrc9h37-wireguard-0.0.20180413
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0wsbdad9jj57hhd73mpga9vqhnrc9h37-wireguard-0.0.20180413/lib
patching script interpreter paths in /nix/store/0wsbdad9jj57hhd73mpga9vqhnrc9h37-wireguard-0.0.20180413
checking for references to /build in /nix/store/0wsbdad9jj57hhd73mpga9vqhnrc9h37-wireguard-0.0.20180413...
/nix/store/0wsbdad9jj57hhd73mpga9vqhnrc9h37-wireguard-0.0.20180413
```

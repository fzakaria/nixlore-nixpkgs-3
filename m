From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: fix up text, maintainer, and version
Date: Tue, 22 May 2018 01:02:56 +0000
Message-ID: <40903.c390830230@nixpkgs.nixlore.dev>
In-Reply-To: <40903@nixpkgs.nixlore.dev>
References: <40903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40903#issuecomment-390830230
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40903&attempt_id=d1b41c32-0eee-4dbd-b6e4-cb8345cd25f3)

Attempted: linuxPackages.wireguard, wireguard-tools

Partial log (click to expand)
```
  INSTALL /build/source/src/wireguard.ko
  DEPMOD  4.14.42
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ywfqmk8sckyj4j40q6176kch8xmgf92g-wireguard-0.0.20180519
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ywfqmk8sckyj4j40q6176kch8xmgf92g-wireguard-0.0.20180519/lib
patching script interpreter paths in /nix/store/ywfqmk8sckyj4j40q6176kch8xmgf92g-wireguard-0.0.20180519
checking for references to /build in /nix/store/ywfqmk8sckyj4j40q6176kch8xmgf92g-wireguard-0.0.20180519...
/nix/store/ywfqmk8sckyj4j40q6176kch8xmgf92g-wireguard-0.0.20180519
/nix/store/2kx0lr9pr0rq2g7rywxf6x443srvi0zc-wireguard-tools-0.0.20180519
```

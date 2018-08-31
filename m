From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.17 -> 4.18
Date: Fri, 31 Aug 2018 16:10:37 +0000
Message-ID: <45833.c417713078@nixpkgs.nixlore.dev>
In-Reply-To: <45833@nixpkgs.nixlore.dev>
References: <45833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45833#issuecomment-417713078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45833&attempt_id=23778d48-3952-41c4-9aca-fc5aa573a554)

Attempted: networkmanager

The following builds were skipped because they don't evaluate on aarch64-linux: rdma-core

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2/lib  /nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2/libexec  /nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2/bin  /nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2/sbin
patching script interpreter paths in /nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2
checking for references to /build in /nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2...
moving /nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2/sbin/* to /nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/xa5ba4wnycqfc70bbxj9gnynymqvj6a9-network-manager-1.12.2-dev
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xa5ba4wnycqfc70bbxj9gnynymqvj6a9-network-manager-1.12.2-dev/lib
patching script interpreter paths in /nix/store/xa5ba4wnycqfc70bbxj9gnynymqvj6a9-network-manager-1.12.2-dev
checking for references to /build in /nix/store/xa5ba4wnycqfc70bbxj9gnynymqvj6a9-network-manager-1.12.2-dev...
/nix/store/lr033w6cy2wgz4xwb5r5z2r1nd08jmnc-network-manager-1.12.2
```

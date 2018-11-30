From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptables: 1.6.2 -> 1.8.2
Date: Fri, 30 Nov 2018 00:05:18 +0000
Message-ID: <51252.c443040608@nixpkgs.nixlore.dev>
In-Reply-To: <51252@nixpkgs.nixlore.dev>
References: <51252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51252#issuecomment-443040608
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51252&attempt_id=97784db9-adc1-4af7-b27b-d1a3d33d5a64)

Attempted: iptables

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/mn46pgpia89gmb0kvqgbcdl80922lpvk-iptables-1.8.2/lib  /nix/store/mn46pgpia89gmb0kvqgbcdl80922lpvk-iptables-1.8.2/bin  /nix/store/mn46pgpia89gmb0kvqgbcdl80922lpvk-iptables-1.8.2/sbin
patching script interpreter paths in /nix/store/mn46pgpia89gmb0kvqgbcdl80922lpvk-iptables-1.8.2
checking for references to /build/ in /nix/store/mn46pgpia89gmb0kvqgbcdl80922lpvk-iptables-1.8.2...
moving /nix/store/mn46pgpia89gmb0kvqgbcdl80922lpvk-iptables-1.8.2/sbin/* to /nix/store/mn46pgpia89gmb0kvqgbcdl80922lpvk-iptables-1.8.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/hsd7cxchwbmarsid0nr071nbaagp82af-iptables-1.8.2-dev
strip is /nix/store/0z21vv6i3bg0p5k7pf0cg5qzv2psnpr7-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hsd7cxchwbmarsid0nr071nbaagp82af-iptables-1.8.2-dev/lib
patching script interpreter paths in /nix/store/hsd7cxchwbmarsid0nr071nbaagp82af-iptables-1.8.2-dev
checking for references to /build/ in /nix/store/hsd7cxchwbmarsid0nr071nbaagp82af-iptables-1.8.2-dev...
/nix/store/mn46pgpia89gmb0kvqgbcdl80922lpvk-iptables-1.8.2
```

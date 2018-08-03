From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Fri, 03 Aug 2018 23:52:01 +0000
Message-ID: <44037.c410403634@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-410403634
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=b43e1b72-5738-43d6-8640-2e91df664a1e)

Attempted: networkmanager

Partial log (click to expand)
```
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhckak43rwcibxrhzs86cm63xyar4752-network-manager-1.12.2/lib  /nix/store/hhckak43rwcibxrhzs86cm63xyar4752-network-manager-1.12.2/libexec  /nix/store/hhckak43rwcibxrhzs86cm63xyar4752-network-manager-1.12.2/bin  /nix/store/hhckak43rwcibxrhzs86cm63xyar4752-network-manager-1.12.2/sbin
patching script interpreter paths in /nix/store/hhckak43rwcibxrhzs86cm63xyar4752-network-manager-1.12.2
checking for references to /build in /nix/store/hhckak43rwcibxrhzs86cm63xyar4752-network-manager-1.12.2...
moving /nix/store/hhckak43rwcibxrhzs86cm63xyar4752-network-manager-1.12.2/sbin/* to /nix/store/hhckak43rwcibxrhzs86cm63xyar4752-network-manager-1.12.2/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/8q8xi8l17pd1943wf389rmyad230406f-network-manager-1.12.2-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8q8xi8l17pd1943wf389rmyad230406f-network-manager-1.12.2-dev/lib
patching script interpreter paths in /nix/store/8q8xi8l17pd1943wf389rmyad230406f-network-manager-1.12.2-dev
checking for references to /build in /nix/store/8q8xi8l17pd1943wf389rmyad230406f-network-manager-1.12.2-dev...
```

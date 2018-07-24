From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Tue, 24 Jul 2018 13:56:30 +0000
Message-ID: <44037.c407415574@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-407415574
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=19d2048f-aaf3-4689-bce8-27714b3e5f1e)

Attempted: networkmanagerapplet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/csm22sb6ra3l8i57mc585pbirq8s72x4-network-manager-applet-1.8.14-dev
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/csm22sb6ra3l8i57mc585pbirq8s72x4-network-manager-applet-1.8.14-dev/lib
patching script interpreter paths in /nix/store/csm22sb6ra3l8i57mc585pbirq8s72x4-network-manager-applet-1.8.14-dev
checking for references to /build in /nix/store/csm22sb6ra3l8i57mc585pbirq8s72x4-network-manager-applet-1.8.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/x3rv2b8zr43n4ql3465sv0z03q5x451p-network-manager-applet-1.8.14-devdoc
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/x3rv2b8zr43n4ql3465sv0z03q5x451p-network-manager-applet-1.8.14-devdoc
checking for references to /build in /nix/store/x3rv2b8zr43n4ql3465sv0z03q5x451p-network-manager-applet-1.8.14-devdoc...
/nix/store/wq3x44jidc2ssv2ymk76yskcs5qglrn2-network-manager-applet-1.8.14
```

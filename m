From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Sat, 04 Aug 2018 00:07:13 +0000
Message-ID: <44037.c410405266@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-410405266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=18bf0b1d-8d6b-4103-9ba6-ef51dc206a0e)

Attempted: networkmanagerapplet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/qcym18cvklz9728wkimz8q06v9pa0jhi-network-manager-applet-1.8.14-dev
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qcym18cvklz9728wkimz8q06v9pa0jhi-network-manager-applet-1.8.14-dev/lib
patching script interpreter paths in /nix/store/qcym18cvklz9728wkimz8q06v9pa0jhi-network-manager-applet-1.8.14-dev
checking for references to /build in /nix/store/qcym18cvklz9728wkimz8q06v9pa0jhi-network-manager-applet-1.8.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/r2d2p8ll9ma81pjymksa9jpwgd7swfa8-network-manager-applet-1.8.14-devdoc
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/r2d2p8ll9ma81pjymksa9jpwgd7swfa8-network-manager-applet-1.8.14-devdoc
checking for references to /build in /nix/store/r2d2p8ll9ma81pjymksa9jpwgd7swfa8-network-manager-applet-1.8.14-devdoc...
/nix/store/ddgrvlyk1z36gamvywgq709hr5f0n5wn-network-manager-applet-1.8.14
```

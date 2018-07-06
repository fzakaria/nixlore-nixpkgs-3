From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanagerapplet: 1.8.10 -> 1.8.14
Date: Fri, 06 Jul 2018 17:17:55 +0000
Message-ID: <43123.c403095824@nixpkgs.nixlore.dev>
In-Reply-To: <43123@nixpkgs.nixlore.dev>
References: <43123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43123#issuecomment-403095824
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43123&attempt_id=823e6de1-64e1-4084-ab22-edf10d7ae5b3)

Attempted: networkmanagerapplet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/bn3m678d9b1cz6gpsqvdk7d0qq3jggjg-network-manager-applet-1.8.14-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bn3m678d9b1cz6gpsqvdk7d0qq3jggjg-network-manager-applet-1.8.14-dev/lib
patching script interpreter paths in /nix/store/bn3m678d9b1cz6gpsqvdk7d0qq3jggjg-network-manager-applet-1.8.14-dev
checking for references to /build in /nix/store/bn3m678d9b1cz6gpsqvdk7d0qq3jggjg-network-manager-applet-1.8.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/7sby93dsrh9q1cxkxnsw4psm9j5dzlis-network-manager-applet-1.8.14-devdoc
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7sby93dsrh9q1cxkxnsw4psm9j5dzlis-network-manager-applet-1.8.14-devdoc
checking for references to /build in /nix/store/7sby93dsrh9q1cxkxnsw4psm9j5dzlis-network-manager-applet-1.8.14-devdoc...
/nix/store/x9aws9k4v1kivvsvi555qx23gxwj2ch7-network-manager-applet-1.8.14
```

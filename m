From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] networkmanager: fix VPN activation through nm-applet
Date: Sat, 04 Aug 2018 00:07:14 +0000
Message-ID: <44037.c410405268@nixpkgs.nixlore.dev>
In-Reply-To: <44037@nixpkgs.nixlore.dev>
References: <44037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44037#issuecomment-410405268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44037&attempt_id=eb40f3ba-3af7-4e28-b095-434f3eea86d4)

Attempted: networkmanagerapplet

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/d7cs8109acdj5ssj75sa1ms7bp4z8bs2-network-manager-applet-1.8.14-dev
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d7cs8109acdj5ssj75sa1ms7bp4z8bs2-network-manager-applet-1.8.14-dev/lib
patching script interpreter paths in /nix/store/d7cs8109acdj5ssj75sa1ms7bp4z8bs2-network-manager-applet-1.8.14-dev
checking for references to /build in /nix/store/d7cs8109acdj5ssj75sa1ms7bp4z8bs2-network-manager-applet-1.8.14-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/s0icj235xbvgj9nd27347immkcggkr9d-network-manager-applet-1.8.14-devdoc
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/s0icj235xbvgj9nd27347immkcggkr9d-network-manager-applet-1.8.14-devdoc
checking for references to /build in /nix/store/s0icj235xbvgj9nd27347immkcggkr9d-network-manager-applet-1.8.14-devdoc...
/nix/store/almhw8kpsddgw95yg9knrmc10vifzkh0-network-manager-applet-1.8.14
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 5.2.8 -> 5.2.10
Date: Tue, 01 May 2018 22:39:09 +0000
Message-ID: <39836.c385811372@nixpkgs.nixlore.dev>
In-Reply-To: <39836@nixpkgs.nixlore.dev>
References: <39836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39836#issuecomment-385811372
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39836&attempt_id=ae16174d-310c-4bdf-81af-ca995f9529e8)

Attempted: virtualbox

Partial log (click to expand)
```
kBuild: Compiling VBoxDD - /build/VirtualBox-5.2.10/src/VBox/Devices/Network/slirp/bsd/kern/uipc_mbuf2.c
kBuild: Compiling VBoxDD - /build/VirtualBox-5.2.10/src/VBox/Devices/Network/slirp/bsd/amd64/in_cksum.c
kBuild: Compiling VBoxDD - /build/VirtualBox-5.2.10/src/VBox/Devices/Storage/DrvHostBase-linux.cpp
kBuild: Compiling VBoxDD - /build/VirtualBox-5.2.10/src/VBox/Devices/USB/USBProxyDevice.cpp
kBuild: Compiling VBoxDD - /build/VirtualBox-5.2.10/src/VBox/Devices/USB/linux/USBProxyDevice-linux.cpp
kBuild: Compiling VBoxDD - /build/VirtualBox-5.2.10/src/VBox/Devices/Network/DrvTAP.cpp
kBuild: Compiling VBoxDD - /build/VirtualBox-5.2.10/src/VBox/Devices/Parallel/DrvHostParallel.cpp
kBuild: Compiling VBoxDD - /build/VirtualBox-5.2.10/src/VBox/Devices/Serial/DrvHostSerial.cpp
building of '/nix/store/i2pxc3pwss61w5d0ff80vfziamzc1rrj-virtualbox-5.2.10.drv' timed out after 3600 seconds
error: build of '/nix/store/i2pxc3pwss61w5d0ff80vfziamzc1rrj-virtualbox-5.2.10.drv' failed
```

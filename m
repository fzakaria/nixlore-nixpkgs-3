From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Wed, 28 Feb 2018 16:00:12 +0000
Message-ID: <36127.c369286482@nixpkgs.nixlore.dev>
In-Reply-To: <36127@nixpkgs.nixlore.dev>
References: <36127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36127#issuecomment-369286482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36127&attempt_id=a2400d8f-1796-496a-bc5c-78c08f6cba8f)

Partial log (click to expand)
```
kBuild: Compiling VBoxManage - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Frontends/VBoxManage/VBoxManageDebugVM.cpp
kBuild: Compiling VBoxManage - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Frontends/VBoxManage/VBoxManageDHCPServer.cpp
kBuild: Compiling VBoxManage - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Frontends/VBoxManage/VBoxManageDisk.cpp
kBuild: Compiling VBoxManage - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Frontends/VBoxManage/VBoxManageGuestCtrl.cpp
kBuild: Compiling VBoxManage - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Frontends/VBoxManage/VBoxManageGuestCtrlListener.cpp
kBuild: Compiling VBoxManage - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Frontends/VBoxManage/VBoxManageGuestProp.cpp
building of ‘/nix/store/nswmjwqm4mccvdds64xz7mc56wm19dx3-virtualbox-5.2.8.drv’ timed out after 1800 seconds
cannot build derivation ‘/nix/store/6nrvrjda21vrxrfbvmnf1mbbhjg5xgsz-virtualbox-modules-5.2.8-4.14.22.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/asbpdfpyldqsh7cz4lp23ajhg4kvjw05-virtualbox-modules-5.2.8-4.15.6.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/6nrvrjda21vrxrfbvmnf1mbbhjg5xgsz-virtualbox-modules-5.2.8-4.14.22.drv’, ‘/nix/store/asbpdfpyldqsh7cz4lp23ajhg4kvjw05-virtualbox-modules-5.2.8-4.15.6.drv’ failed
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Sat, 10 Mar 2018 02:00:48 +0000
Message-ID: <36713.c371993482@nixpkgs.nixlore.dev>
In-Reply-To: <36713@nixpkgs.nixlore.dev>
References: <36713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36713#issuecomment-371993482
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36713&attempt_id=d3c8f188-e2c1-4105-8c8f-1901c7a7c79a)

Partial log (click to expand)
```
kBuild: xsltproc autogen events - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Main/idl/comimpl.xsl
kBuild: Compiling VBoxC - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/Main/VBoxEvents.cpp
kBuild: Generating SchemaDefs - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/Main/SchemaDefs.cpp
kBuild: Compiling VBoxC - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/Main/SchemaDefs.cpp
kBuild: Compiling VBoxC - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Devices/Audio/AudioMixBuffer.cpp
kBuild: Compiling VBoxC - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Devices/Audio/DrvAudioCommon.cpp
kBuild: Compiling VBoxC - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Main/src-client/DrvAudioVRDE.cpp
kBuild: Compiling VBoxC - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/src/VBox/Main/src-client/GuestSessionImplTasks.cpp
building of ‘/nix/store/1b3bb7qbxprg9l7rv7whwq6c07xs1k9g-virtualbox-5.2.8.drv’ timed out after 3600 seconds
error: build of ‘/nix/store/1b3bb7qbxprg9l7rv7whwq6c07xs1k9g-virtualbox-5.2.8.drv’ failed
```

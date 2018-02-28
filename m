From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Wed, 28 Feb 2018 16:31:15 +0000
Message-ID: <36127.c369297105@nixpkgs.nixlore.dev>
In-Reply-To: <36127@nixpkgs.nixlore.dev>
References: <36127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36127#issuecomment-369297105
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36127&attempt_id=da15f940-d137-4298-858a-78abd35e8119)

Partial log (click to expand)
```
kBuild: Compiling VBoxAPIWrap - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/VBoxAPIWrap/MediumAttachmentWrap.cpp
kBuild: Compiling VBoxAPIWrap - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/VBoxAPIWrap/TokenWrap.cpp
kBuild: Compiling VBoxAPIWrap - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/VBoxAPIWrap/KeyboardWrap.cpp
kBuild: Compiling VBoxAPIWrap - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/VBoxAPIWrap/MouseWrap.cpp
kBuild: Compiling VBoxAPIWrap - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/VBoxAPIWrap/FramebufferOverlayWrap.cpp
kBuild: Compiling VBoxAPIWrap - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/VBoxAPIWrap/DisplayWrap.cpp
kBuild: Compiling VBoxAPIWrap - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/VBoxAPIWrap/NetworkAdapterWrap.cpp
kBuild: Compiling VBoxAPIWrap - /tmp/nix-build-virtualbox-5.2.8.drv-0/VirtualBox-5.2.8/out/linux.amd64/release/obj/VBoxAPIWrap/SerialPortWrap.cpp
building of ‘/nix/store/d3bv6f8pslb79mqmfw0aa7h798f38820-virtualbox-5.2.8.drv’ timed out after 1800 seconds
error: build of ‘/nix/store/d3bv6f8pslb79mqmfw0aa7h798f38820-virtualbox-5.2.8.drv’ failed
```

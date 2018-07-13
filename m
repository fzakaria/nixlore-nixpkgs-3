From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Fri, 13 Jul 2018 17:02:34 +0000
Message-ID: <43087.c404893349@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-404893349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43087&attempt_id=427918ea-59f7-46cb-be30-43155ecef0ac)

Attempted: networkmanager, networkmanager-openvpn

Partial log (click to expand)
```
shrinking /nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4/libexec/nm-openvpn-service
shrinking /nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4/lib/NetworkManager/libnm-openvpn-properties.so
shrinking /nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4/lib/NetworkManager/libnm-vpn-plugin-openvpn-editor.so
shrinking /nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4/lib/NetworkManager/libnm-vpn-plugin-openvpn.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4/lib  /nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4/libexec
patching script interpreter paths in /nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4
checking for references to /build in /nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4...
/nix/store/yasvph0qbn2hvn05ml81lgbjyaanh89l-network-manager-1.12.0
/nix/store/1n119sbi0d3wvcf482vharyx2blbd95m-NetworkManager-openvpn-gnome-1.8.4
```

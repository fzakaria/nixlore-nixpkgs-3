From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Thu, 05 Jul 2018 22:21:20 +0000
Message-ID: <43087.c402869667@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-402869667
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43087&attempt_id=a69c4ee4-2644-4cf8-90a0-792451047c62)

Attempted: networkmanager, networkmanager-openvpn

Partial log (click to expand)
```
shrinking /nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4/libexec/nm-openvpn-service
shrinking /nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4/lib/NetworkManager/libnm-openvpn-properties.so
shrinking /nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4/lib/NetworkManager/libnm-vpn-plugin-openvpn-editor.so
shrinking /nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4/lib/NetworkManager/libnm-vpn-plugin-openvpn.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4/lib  /nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4/libexec
patching script interpreter paths in /nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4
checking for references to /build in /nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4...
/nix/store/f5gjmgz8ag67przsbrpw5hh6dg8gvjlm-network-manager-1.12.0
/nix/store/7i6yf0pm5khb7417axqhf8afjb9wnsb4-NetworkManager-openvpn-gnome-1.8.4
```

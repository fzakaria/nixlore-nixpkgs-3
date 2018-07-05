From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Thu, 05 Jul 2018 22:51:58 +0000
Message-ID: <43087.c402874920@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-402874920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43087&attempt_id=6dbd8af3-3417-4413-8481-9ce1e162cb26)

Attempted: networkmanager, networkmanager-openvpn

Partial log (click to expand)
```
shrinking /nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4/lib/NetworkManager/libnm-vpn-plugin-openvpn.so
shrinking /nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4/libexec/nm-openvpn-auth-dialog
shrinking /nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4/libexec/nm-openvpn-service-openvpn-helper
shrinking /nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4/libexec/nm-openvpn-service
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4/lib  /nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4/libexec
patching script interpreter paths in /nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4
checking for references to /build in /nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4...
/nix/store/ph49ghn6ng8s3s0fzm5ri2xj8q6bsvka-network-manager-1.12.0
/nix/store/jkw5hlfmd2qajaw866h1lrmc4xsnhk9y-NetworkManager-openvpn-gnome-1.8.4
```

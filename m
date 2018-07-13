From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_network-manager:_1.10.6_=E2=86=92_1.12.0?=
Date: Fri, 13 Jul 2018 18:21:50 +0000
Message-ID: <43087.c404914037@nixpkgs.nixlore.dev>
In-Reply-To: <43087@nixpkgs.nixlore.dev>
References: <43087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43087#issuecomment-404914037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43087&attempt_id=5ef7d1e1-db66-4603-a3f2-15c22f580467)

Attempted: networkmanager, networkmanager-openvpn

Partial log (click to expand)
```
shrinking /nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4/lib/NetworkManager/libnm-vpn-plugin-openvpn.so
shrinking /nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4/libexec/nm-openvpn-auth-dialog
shrinking /nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4/libexec/nm-openvpn-service-openvpn-helper
shrinking /nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4/libexec/nm-openvpn-service
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4/lib  /nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4/libexec
patching script interpreter paths in /nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4
checking for references to /build in /nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4...
/nix/store/g1p07904masmxqkkwbxng8ydgncm7n0z-network-manager-1.12.0
/nix/store/bs7z9sv16a1i4pc6y37702ql2ia33hvx-NetworkManager-openvpn-gnome-1.8.4
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-vpnc: 1.2.4 -> 1.2.6
Date: Mon, 23 Jul 2018 21:40:01 +0000
Message-ID: <44032.c407210012@nixpkgs.nixlore.dev>
In-Reply-To: <44032@nixpkgs.nixlore.dev>
References: <44032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44032#issuecomment-407210012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44032&attempt_id=5d7c6788-43c7-4c05-980d-e28d88962430)

Attempted: networkmanager-vpnc

Partial log (click to expand)
```
shrinking /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6/lib/NetworkManager/libnm-vpn-plugin-vpnc-editor.so
shrinking /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6/lib/NetworkManager/libnm-vpnc-properties.so
shrinking /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-service
shrinking /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-service-vpnc-helper
shrinking /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-auth-dialog
strip is /nix/store/fzsyclvxz1p2ia83caniy93v8cwarg0j-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6/lib  /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6/libexec
patching script interpreter paths in /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6
checking for references to /build in /nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6...
/nix/store/sbwzwjkwl4rhqcr7zlvdjk43i8pr4mlr-NetworkManager-vpnc-gnome-1.2.6
```

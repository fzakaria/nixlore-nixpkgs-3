From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-vpnc: 1.2.4 -> 1.2.6
Date: Mon, 23 Jul 2018 21:39:56 +0000
Message-ID: <44031.c407209997@nixpkgs.nixlore.dev>
In-Reply-To: <44031@nixpkgs.nixlore.dev>
References: <44031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44031#issuecomment-407209997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44031&attempt_id=6d43e777-3935-4586-8e6e-ec339ae495be)

Attempted: networkmanager-vpnc

Partial log (click to expand)
```
shrinking /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6/lib/NetworkManager/libnm-vpn-plugin-vpnc-editor.so
shrinking /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6/lib/NetworkManager/libnm-vpn-plugin-vpnc.so
shrinking /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-auth-dialog
shrinking /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-service-vpnc-helper
shrinking /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-service
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6/lib  /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6/libexec
patching script interpreter paths in /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6
checking for references to /build in /nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6...
/nix/store/awqzr3bijmbrzn3hc9w07njhvq2z2wcm-NetworkManager-vpnc-gnome-1.2.6
```

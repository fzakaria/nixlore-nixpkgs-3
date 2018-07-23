From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networkmanager-vpnc: 1.2.4 -> 1.2.6
Date: Mon, 23 Jul 2018 21:39:18 +0000
Message-ID: <44031.c407209861@nixpkgs.nixlore.dev>
In-Reply-To: <44031@nixpkgs.nixlore.dev>
References: <44031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44031#issuecomment-407209861
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44031&attempt_id=559b509a-4611-4a1d-97b9-a54521d9ba5e)

Attempted: networkmanager-vpnc

Partial log (click to expand)
```
shrinking /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-auth-dialog
shrinking /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-service-vpnc-helper
shrinking /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6/libexec/nm-vpnc-service
shrinking /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6/lib/NetworkManager/libnm-vpn-plugin-vpnc.so
shrinking /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6/lib/NetworkManager/libnm-vpn-plugin-vpnc-editor.so
shrinking /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6/lib/NetworkManager/libnm-vpnc-properties.so
strip is /nix/store/k8b9hqv58dd1z0j4ikak24ykndcm91s6-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6/lib  /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6/libexec
patching script interpreter paths in /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6
checking for references to /build in /nix/store/z52rss218x8imp6wg36h1d20l9kwf0dz-NetworkManager-vpnc-gnome-1.2.6...
```

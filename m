From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.5.0 -> 1.6.0
Date: Fri, 02 Mar 2018 02:56:23 +0000
Message-ID: <35936.c369804919@nixpkgs.nixlore.dev>
In-Reply-To: <35936@nixpkgs.nixlore.dev>
References: <35936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35936#issuecomment-369804919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35936&attempt_id=8b2c5ee0-d352-4912-95ec-140f59d3a02e)

Partial log (click to expand)
```
shrinking /nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4/lib/NetworkManager/libnm-vpn-plugin-fortisslvpn-editor.so
shrinking /nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4/lib/NetworkManager/libnm-vpn-plugin-fortisslvpn.so
shrinking /nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4/lib/NetworkManager/libnm-fortisslvpn-properties.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4/lib  /nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4/libexec 
patching script interpreter paths in /nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4
checking for references to /tmp/nix-build-NetworkManager-fortisslvpn-gnome-1.2.4.drv-0 in /nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4...
/nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4
/nix/store/wj4dlazd3lk41w7865iyl082s5pk6g2a-openfortivpn-1.6.0
/nix/store/phg5gcbc5ch09ffwpl9ir9fp073br69h-NetworkManager-fortisslvpn-gnome-1.2.4
```

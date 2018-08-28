From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Drop libnm-gtk
Date: Tue, 28 Aug 2018 13:50:01 +0000
Message-ID: <45707.c416591224@nixpkgs.nixlore.dev>
In-Reply-To: <45707@nixpkgs.nixlore.dev>
References: <45707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45707#issuecomment-416591224
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45707&attempt_id=b8c8916f-ea9b-4400-ba63-bbcda11d00cb)

Attempted: networkmanager-fortisslvpn, networkmanager-iodine, networkmanager-l2tp, networkmanager-openvpn, networkmanager-vpnc, networkmanager_strongswan, networkmanagerapplet

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/ybdsb07clqb05889hndrv9pdyx6j5xv7-NetworkManager-vpnc-gnome-1.2.6/lib  /nix/store/ybdsb07clqb05889hndrv9pdyx6j5xv7-NetworkManager-vpnc-gnome-1.2.6/libexec
patching script interpreter paths in /nix/store/ybdsb07clqb05889hndrv9pdyx6j5xv7-NetworkManager-vpnc-gnome-1.2.6
/nix/store/ppm4k22lxnrz0k2jcxi0fgd24r9l3nbi-NetworkManager-fortisslvpn-gnome-1.2.8
checking for references to /build in /nix/store/ybdsb07clqb05889hndrv9pdyx6j5xv7-NetworkManager-vpnc-gnome-1.2.6...
/nix/store/knz30hkv7ia791cfff378cbh0m0sfg07-NetworkManager-iodine-gnome-1.2.0
/nix/store/8g0ilyrb3jyg1r8klxqxvk5labikfd39-NetworkManager-l2tp-gnome-1.2.10
/nix/store/166lwi12brx9paplz6787ywzri8qayf0-NetworkManager-openvpn-gnome-1.8.4
/nix/store/ybdsb07clqb05889hndrv9pdyx6j5xv7-NetworkManager-vpnc-gnome-1.2.6
/nix/store/00v72m72vqranbnbp4pkkjngx5hw8ln2-NetworkManager-strongswan-1.4.4
/nix/store/bxfqxkknsadrzxvxq7xvxcj5jv2jbrxb-network-manager-applet-1.8.16
```

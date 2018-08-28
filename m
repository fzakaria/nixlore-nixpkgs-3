From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Drop libnm-gtk
Date: Tue, 28 Aug 2018 13:52:58 +0000
Message-ID: <45707.c416592268@nixpkgs.nixlore.dev>
In-Reply-To: <45707@nixpkgs.nixlore.dev>
References: <45707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45707#issuecomment-416592268
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45707&attempt_id=9724aab6-485b-4ff9-a85e-91a2425ab3d1)

Attempted: networkmanager-fortisslvpn, networkmanager-iodine, networkmanager-l2tp, networkmanager-openvpn, networkmanager-vpnc, networkmanager_strongswan, networkmanagerapplet

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/44b1md65ggdxldysyxy9gqvjjji2233v-NetworkManager-openvpn-gnome-1.8.4/lib  /nix/store/44b1md65ggdxldysyxy9gqvjjji2233v-NetworkManager-openvpn-gnome-1.8.4/libexec
patching script interpreter paths in /nix/store/44b1md65ggdxldysyxy9gqvjjji2233v-NetworkManager-openvpn-gnome-1.8.4
checking for references to /build in /nix/store/44b1md65ggdxldysyxy9gqvjjji2233v-NetworkManager-openvpn-gnome-1.8.4...
/nix/store/g9xx5zpfj635rl75rnwmjvjra372dgrb-NetworkManager-fortisslvpn-gnome-1.2.8
/nix/store/rj12xlg88k91i2n6wxj54hasslsrf4yp-NetworkManager-iodine-gnome-1.2.0
/nix/store/xmkxagvvypkpylh32z72acy94211b0vk-NetworkManager-l2tp-gnome-1.2.10
/nix/store/44b1md65ggdxldysyxy9gqvjjji2233v-NetworkManager-openvpn-gnome-1.8.4
/nix/store/k2df8jmq6sfhfgmgqyq8a340qbbc3vf7-NetworkManager-vpnc-gnome-1.2.6
/nix/store/1q3m3zhsz89pc7a19f746bzp4mrx7xj9-NetworkManager-strongswan-1.4.4
/nix/store/cksfqvk7pqqi0mfldihmlk86nmhs1pzi-network-manager-applet-1.8.16
```

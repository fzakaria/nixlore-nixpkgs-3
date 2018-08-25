From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome cleanup
Date: Sat, 25 Aug 2018 20:11:55 +0000
Message-ID: <45627.c415993684@nixpkgs.nixlore.dev>
In-Reply-To: <45627@nixpkgs.nixlore.dev>
References: <45627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45627#issuecomment-415993684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45627&attempt_id=b82f8409-f030-4a49-a4a6-60478584724c)

Attempted: gnome3.gnome-desktop, gnome3.gnome-keyring, modemmanager, pan, umockdev, xfce.xfce4-settings

Partial log (click to expand)
```
shrinking /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1/bin/xfce4-keyboard-settings
shrinking /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1/bin/xfce4-appearance-settings
shrinking /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1/bin/xfsettingsd
shrinking /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1/bin/xfce4-mouse-settings
shrinking /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1/bin/xfce4-settings-manager
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1/lib  /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1/bin
patching script interpreter paths in /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1
/nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1/lib/xfce4/settings/appearance-install-theme: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/lrj845m16v5pzpws5vhf461i11bwlcbi-xfce4-settings-4.12.1...
```

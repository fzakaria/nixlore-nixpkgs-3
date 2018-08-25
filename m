From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome cleanup
Date: Sat, 25 Aug 2018 16:00:03 +0000
Message-ID: <45627.c415978898@nixpkgs.nixlore.dev>
In-Reply-To: <45627@nixpkgs.nixlore.dev>
References: <45627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45627#issuecomment-415978898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45627&attempt_id=bad7564b-3a30-4e93-a56c-f19713e5ba8f)

Attempted: gnome3.gnome-desktop, gnome3.gnome-keyring, modemmanager, pan, umockdev, xfce.xfce4-settings

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/rsxb6z2nsgjk1cmn4490bimlq80r9fbv-gnome-keyring-3.28.2/lib  /nix/store/rsxb6z2nsgjk1cmn4490bimlq80r9fbv-gnome-keyring-3.28.2/bin
patching script interpreter paths in /nix/store/rsxb6z2nsgjk1cmn4490bimlq80r9fbv-gnome-keyring-3.28.2
checking for references to /build in /nix/store/rsxb6z2nsgjk1cmn4490bimlq80r9fbv-gnome-keyring-3.28.2...
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
/nix/store/3sj5l0ly8cjwxivijv01j8jrklr700la-gnome-desktop-3.28.2
/nix/store/rsxb6z2nsgjk1cmn4490bimlq80r9fbv-gnome-keyring-3.28.2
/nix/store/3c3lc1vcp0jmp2hj5i9qgaw5p362k9vm-modem-manager-1.7.990
/nix/store/ykgx9hwpf4lr4lywdd8mxkcva9nhazak-pan-0.145
/nix/store/0m11px8yiy1aiw9i4x6ibqx66lmmb6d3-umockdev-0.11.3-bin
/nix/store/sxyjbc9ad3r1xy7zbpf72n4hdm1zsxjd-xfce4-settings-4.12.1
```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elementary-xfce-icon-theme: 0.12 -> 0.13
Date: Mon, 17 Sep 2018 22:47:21 +0000
Message-ID: <46809.c422196488@nixpkgs.nixlore.dev>
In-Reply-To: <46809@nixpkgs.nixlore.dev>
References: <46809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46809#issuecomment-422196488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46809&attempt_id=e9504e17-fce0-40ed-b5d6-b3d7be69ff5c)

Attempted: elementary-xfce-icon-theme

Partial log (click to expand)
```
gtk-update-icon-cache -f //nix/store/7rbhwgyk30lldnljxzylaf3bwfv1bcpr-elementary-xfce-icon-theme-0.13/share/icons/elementary-xfce-darkest
gtk-update-icon-cache: Cache file created successfully.
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/7rbhwgyk30lldnljxzylaf3bwfv1bcpr-elementary-xfce-icon-theme-0.13
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/7rbhwgyk30lldnljxzylaf3bwfv1bcpr-elementary-xfce-icon-theme-0.13
checking for references to /build in /nix/store/7rbhwgyk30lldnljxzylaf3bwfv1bcpr-elementary-xfce-icon-theme-0.13...
/nix/store/7rbhwgyk30lldnljxzylaf3bwfv1bcpr-elementary-xfce-icon-theme-0.13
```

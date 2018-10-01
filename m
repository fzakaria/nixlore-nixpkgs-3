From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elementary-xfce-icon-theme: 0.13 -> 0.13.1
Date: Mon, 01 Oct 2018 19:27:20 +0000
Message-ID: <47614.c426032526@nixpkgs.nixlore.dev>
In-Reply-To: <47614@nixpkgs.nixlore.dev>
References: <47614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47614#issuecomment-426032526
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47614&attempt_id=ec8c8749-76d7-4038-a47d-b84cb12efb22)

Attempted: elementary-xfce-icon-theme

Partial log (click to expand)
```
gtk-update-icon-cache -f //nix/store/11wlqgwkhyj5yl17b0a8yj0s89jlkswx-elementary-xfce-icon-theme-0.13.1/share/icons/elementary-xfce-darkest
gtk-update-icon-cache: Cache file created successfully.
glibPreFixupPhase
hicolorPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/11wlqgwkhyj5yl17b0a8yj0s89jlkswx-elementary-xfce-icon-theme-0.13.1
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/11wlqgwkhyj5yl17b0a8yj0s89jlkswx-elementary-xfce-icon-theme-0.13.1
checking for references to /build in /nix/store/11wlqgwkhyj5yl17b0a8yj0s89jlkswx-elementary-xfce-icon-theme-0.13.1...
/nix/store/11wlqgwkhyj5yl17b0a8yj0s89jlkswx-elementary-xfce-icon-theme-0.13.1
```
